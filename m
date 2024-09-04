From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Wed, 04 Sep 2024 07:32:32 +0000
Message-ID: <314313.c2328126572@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2328126572
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/scripts/gitignore` is 0444, and `os.cp` create a file with 0444, which miss write permission. So result in bug. Is it possible to give write permission for /nix/store/XXXX/a/file?
