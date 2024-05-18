From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sat, 18 May 2024 11:08:34 +0000
Message-ID: <312413.rc1605761788@nixpkgs.nixlore.dev>
In-Reply-To: <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1605761788
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python312Packages,

```suggestion
  python3Packages,
```

https://github.com/Fallen-Breath/MCDReforged/blob/850e28fce8ad624fbdd9501f5a5faae3d3ef57f3/setup.py#L23

Does it only support python 3.12 or above elsewhere?
