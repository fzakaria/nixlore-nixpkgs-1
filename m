From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DELETE THIS WRONG ISSUE IF POSSIBLE
Date: Sat, 15 Feb 2025 13:52:52 +0000
Message-ID: <382266.c2660933956@nixpkgs.nixlore.dev>
In-Reply-To: <382266@nixpkgs.nixlore.dev>
References: <382266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382266#issuecomment-2660933956
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at any module in https://github.com/NixOS/nixpkgs/tree/master/nixos/modules, you have to create the group yourself. And as far as the systemd stuff, you can try adding it to `systemd.packages`.


And do not use `systemctl enable` on NixOS, it will not work.
