From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Tue, 21 Nov 2023 07:13:46 +0000
Message-ID: <268800.rc1400115110@nixpkgs.nixlore.dev>
In-Reply-To: <268800.patch.3755aefcb911@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev> <268800.patch.3755aefcb911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#discussion_r1400115110
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "89luca89";
>      repo = finalAttrs.pname;
>      rev = finalAttrs.version;
> -    hash = "sha256-ss8049D6n1V/gDzEMjywDnoke5s2we9j3mO8yta72UA=";
> +    hash = "sha256-AwsRZS296laGFDlV/xGBuWKXuOP2qB+MKGE471BbPt8=";

```suggestion
    hash = "sha256-UWrXpb20IHcwadPpwbhSjvOP1MBXic5ay+nP+OEVQE4=";
```
