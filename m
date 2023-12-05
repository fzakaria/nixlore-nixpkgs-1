From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: 11.6.0 -> 11.6.1
Date: Tue, 05 Dec 2023 10:00:00 +0000
Message-ID: <270455.rc1415272844@nixpkgs.nixlore.dev>
In-Reply-To: <270455.patch.4a8c8831f46b@nixpkgs.nixlore.dev>
References: <270455@nixpkgs.nixlore.dev> <270455.patch.4a8c8831f46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270455#discussion_r1415272844
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
> @@ -7,19 +7,19 @@
> [...]
> -  packageVersion = "11.6.0";
> +  packageVersion = "11.6.1";
>    applicationName = "Floorp";
>    binaryName = "floorp";
>  
>    # Must match the contents of `browser/config/version.txt` in the source tree
> -  version = "155.5.0";
> +  version = "155.6.0";

```suggestion
  version = "115.6.0";
```
