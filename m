From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 01:39:46 +0000
Message-ID: <274052.rc1441182207@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441182207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  pname = "draupnir";
> +  version = "1.85.1";
> +  # NOTE: Hard fork of Mjolnir.
> +  src = fetchFromGitHub {
> +    owner = "the-draupnir-project";
> +    repo = "Draupnir";
> +    rev = "v${version}";
> +    sha256 = "sha256-cXTkdvFYLsfoeVk5WAIABqw+oFynaMlBeBocXaJUO6A=";

```suggestion
    hash = "sha256-cXTkdvFYLsfoeVk5WAIABqw+oFynaMlBeBocXaJUO6A=";
```

Use hash here as well.
