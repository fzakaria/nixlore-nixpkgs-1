From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: replace amazonImage with amazonConfig
Date: Tue, 29 Apr 2025 11:25:34 +0000
Message-ID: <402794.rc2066114622@nixpkgs.nixlore.dev>
In-Reply-To: <402794.patch.c5346ab03fc4@nixpkgs.nixlore.dev>
References: <402794@nixpkgs.nixlore.dev> <402794.patch.c5346ab03fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402794#discussion_r2066114622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -303,12 +303,13 @@ rec {
>      )
>    );
>  
> -  # A disk image that can be imported to Amazon EC2 and registered as an AMI
> -  amazonImage = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (
> +  # The config for A disk image that can be imported to Amazon EC2 and registered as an AMI

```suggestion
  # The config for a disk image that can be imported to Amazon EC2 and registered as an AMI
```
