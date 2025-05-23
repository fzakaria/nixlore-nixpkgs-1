From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Fri, 23 May 2025 07:52:40 +0000
Message-ID: <377614.rc2104029914@nixpkgs.nixlore.dev>
In-Reply-To: <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev> <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#discussion_r2104029914
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -33,15 +33,37 @@
> [...]
> -    hash = "sha256-75kYJXmyags0cW2D5Ksq1uUrFSCAkFOdmn7Ya/6jLXc=";
> -  };
> +  srcs = [
> +    (fetchFromGitHub {
> +      name = "aseprite-source";
> +      owner = "aseprite";
> +      repo = "aseprite";
> +      rev = "v${finalAttrs.version}";

```suggestion
      tag = "v${finalAttrs.version}";
```
