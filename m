From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Sat, 18 Apr 2026 15:07:02 +0000
Message-ID: <339236.c4273965272@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-4273965272
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep `luarocks nix lpeg` works now. Shall we close this ? I find the script quite stable lately. Errors can still be confusing but running with `--debug DEBUG` or `luarocks nix <PACKAGE>` usually clears up any misunderstanding ?!
