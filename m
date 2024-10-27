From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-plus: init at 1.2.4
Date: Sun, 27 Oct 2024 05:07:46 +0000
Message-ID: <351439.rc1817983080@nixpkgs.nixlore.dev>
In-Reply-To: <351439.patch.42a5e01057f3@nixpkgs.nixlore.dev>
References: <351439@nixpkgs.nixlore.dev> <351439.patch.42a5e01057f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351439#discussion_r1817983080
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "warp-plus";
> +  version = "1.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "bepass-org";
> +    repo = "warp-plus";
> +    rev = "v${version}";
> +    sha256 = "sha256-fFyYch14JqXSmnplPJ8c3epOxromZmEJAdcuSgkKbcM=";

```suggestion
    hash = "sha256-fFyYch14JqXSmnplPJ8c3epOxromZmEJAdcuSgkKbcM=";
```
