From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 14 Oct 2025 05:57:30 +0000
Message-ID: <418848.r3333984200@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#pullrequestreview-3333984200
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You'll need to patch `getNodeJsPath` to get modules working:
https://github.com/bitfocus/companion/blob/ddafc6d72747e960346a5678776730be97cbace2/companion/lib/Instance/NodePath.ts#L12-L24

See also `result/share/bitfocus-companion/nodejs-versions.json`.
