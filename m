From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Czkawka missing .desktop file for GUI
Date: Mon, 23 Oct 2023 01:44:23 +0000
Message-ID: <262665.c1774304153@nixpkgs.nixlore.dev>
In-Reply-To: <262665@nixpkgs.nixlore.dev>
References: <262665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262665#issuecomment-1774304153
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @KodyVB 
No worry, please check this
https://github.com/Mic92/nixpkgs-review

You use `--depth=1` when git clone, so the branch commit of the PR is not covered in your local repo.  This possibly creates a problem.  If nixpkgs-review does not work, you can just follow the manual check out the branch and installed it by `nix-env -f /path/to/repo -iA czkawka`
