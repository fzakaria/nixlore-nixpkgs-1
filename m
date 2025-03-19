From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Wed, 19 Mar 2025 03:52:09 +0000
Message-ID: <391108.c2735254247@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-2735254247
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both solutions are feasible, but I prefer the first solution using LoadCredential. You can also refer to [issue](https://github.com/Mic92/sops-nix/issues/198) in the sops-nix repo. Although I may not have time to add this feature recently, I can spare some time for the review.
