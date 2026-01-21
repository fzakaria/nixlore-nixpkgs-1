From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 21 Jan 2026 11:01:44 +0000
Message-ID: <404187.r3686507083@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#pullrequestreview-3686507083
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently, the packages don't build so it must be fix before merging. Moreover, I think it's necessary to patch `webui` options from the config file to be able to run a headless server (without webui). I provided such a patch, but you're free to modify it  however you want.
