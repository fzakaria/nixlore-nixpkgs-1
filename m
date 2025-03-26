From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: --start-minimized flag still spawning a window
Date: Wed, 26 Mar 2025 18:06:14 +0000
Message-ID: <386653.c2755351351@nixpkgs.nixlore.dev>
In-Reply-To: <386653@nixpkgs.nixlore.dev>
References: <386653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386653#issuecomment-2755351351
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce, I used `nix run --impure github:NixOS/nixpkgs#discord -- --start-minimized` (impure so it gets my "allow unfree packages" setting)
