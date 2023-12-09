From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colima: 0.6.5 -> 0.6.7
Date: Sat, 09 Dec 2023 05:37:06 +0000
Message-ID: <273031.rc1421268228@nixpkgs.nixlore.dev>
In-Reply-To: <273031.patch.e377a77e8d79@nixpkgs.nixlore.dev>
References: <273031@nixpkgs.nixlore.dev> <273031.patch.e377a77e8d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273031#discussion_r1421268228
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -17,13 +17,13 @@
> [...]
> +  version = "0.6.6";
>  
>    src = fetchFromGitHub {
>      owner = "abiosoft";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-lIYLoCFYOwu1iqGgE/jhaqrXAL5ooFHDUnwL56qcGIE=";
> +    sha256 = "sha256-kUSRo8fBgeGWVo8aZrdNtbsQKWrBE+qXSi/3NilbRas=";

```suggestion
    hash = "sha256-kUSRo8fBgeGWVo8aZrdNtbsQKWrBE+qXSi/3NilbRas=";
```
