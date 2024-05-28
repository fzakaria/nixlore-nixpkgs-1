From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 12:12:22 +0000
Message-ID: <315274.rc1617134691@nixpkgs.nixlore.dev>
In-Reply-To: <315274@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r1617134691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +}:
> +let
> +  windows-fonts =
> +    {
> +      pname,
> +      version,
> +      url,
> +      sha256,

```suggestion
      hash,
```
