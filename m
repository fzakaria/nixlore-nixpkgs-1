From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Czkawka missing .desktop file for GUI
Date: Sun, 22 Oct 2023 11:15:04 +0000
Message-ID: <262665.c1774065505@nixpkgs.nixlore.dev>
In-Reply-To: <262665@nixpkgs.nixlore.dev>
References: <262665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262665#issuecomment-1774065505
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @KodyVB 

Thanks for reporting this.

I am using `leftwm`, which is not a full desktop, so I am not really using `.desktop` files in my environment.  Could you help to check this on your machine with the following command?  
`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 262720"`

If everything looks good, I will change the PR to ready for review.
