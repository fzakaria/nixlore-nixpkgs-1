From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.13.33 -> 2.13.38
Date: Sun, 26 Nov 2023 03:20:57 +0000
Message-ID: <269947.rc1405311882@nixpkgs.nixlore.dev>
In-Reply-To: <269947.patch.be4673873628@nixpkgs.nixlore.dev>
References: <269947@nixpkgs.nixlore.dev> <269947.patch.be4673873628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269947#discussion_r1405311882
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -138,7 +138,7 @@ with py.pkgs; buildPythonApplication rec {
>  
>    meta = with lib; {
>      description = "Unified tool to manage your AWS services";
> -    homepage = "https://docs.aws.amazon.com/cli/latest/userguide/";
> +    homepage = "http://aws.amazon.com/cli/";

```suggestion
    homepage = "https://aws.amazon.com/cli/";
```
