From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: init at 1.11.1
Date: Fri, 08 Nov 2024 02:57:27 +0000
Message-ID: <354367.rc1833633916@nixpkgs.nixlore.dev>
In-Reply-To: <354367.patch.05ccba8ceef7@nixpkgs.nixlore.dev>
References: <354367@nixpkgs.nixlore.dev> <354367.patch.05ccba8ceef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354367#discussion_r1833633916
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
> @@ -11,18 +11,35 @@
>  , buildPackages
>  , buildDocs ? true
>  , nix-update-script
> +, ninjaRelease ? "latest"

```suggestion
, use_1_11 ? false
```

nit. a bool rather than a string would eliminate the error case of an invalid string and make the below assert unnecessary
