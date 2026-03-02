From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Mon, 02 Mar 2026 05:29:42 +0000
Message-ID: <385735.rc2870580131@nixpkgs.nixlore.dev>
In-Reply-To: <385735.patch.ee699dad3a2b@nixpkgs.nixlore.dev>
References: <385735@nixpkgs.nixlore.dev> <385735.patch.ee699dad3a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385735#discussion_r2870580131
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +flutter335.buildFlutterApplication rec {
> +  pname = "pathplanner";
> +  version = "2026.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mjansen4857";
> +    repo = "pathplanner";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

following `finalAttrs`
