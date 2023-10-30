From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v2ray-core
Date: Mon, 30 Oct 2023 23:20:53 +0000
Message-ID: <263528.c1786195627@nixpkgs.nixlore.dev>
In-Reply-To: <263528@nixpkgs.nixlore.dev>
References: <263528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263528#issuecomment-1786195627
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://hydra.nixos.org/job/nixpkgs/trunk/v2ray.x86_64-linux
> 
> Please try updating your nixpkgs checkout to a commit that contains #262647.

hi ! 
how do this in flake.nix? 
```nix
{
  inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
}
```

https://github.com/NixOS/nix/issues/3920
https://discourse.nixos.org/t/how-do-i-apply-a-github-commit-to-my-configuration-nix/19776
