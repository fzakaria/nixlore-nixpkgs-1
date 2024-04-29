From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy: nginx extension module no longer forwards `X-User`
Date: Mon, 29 Apr 2024 14:33:35 +0000
Message-ID: <305266.c2082913654@nixpkgs.nixlore.dev>
In-Reply-To: <305266@nixpkgs.nixlore.dev>
References: <305266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305266#issuecomment-2082913654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a pretty good idea what it could be. https://github.com/SuperSandro2000/nixos-modules/blob/1aeeba70ada1b0f1f8bc408ea3131882d35f15c3/modules/nginx.nix#L92-L96
