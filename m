From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mk-python-derivation: avoid conversion of disabledTestPaths list to string
Date: Mon, 27 Jan 2025 11:26:32 +0000
Message-ID: <377266.r2575177621@nixpkgs.nixlore.dev>
In-Reply-To: <377266@nixpkgs.nixlore.dev>
References: <377266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377266#pullrequestreview-2575177621
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`escapeShellArgs` is here load bearing, and I'm also against removing the TODO comment for `disabledTests`. Consider instead adding the list to `passthru` instead
