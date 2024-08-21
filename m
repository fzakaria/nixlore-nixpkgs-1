From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:02:27 +0000
Message-ID: <336097.rc1725352980@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725352980
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/d4rkr41n/dracula/default.nix b/pkgs/applications/editors/lapce/plugins/d4rkr41n/dracula/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "d4rkr41n";
> +  name = "dracula";
> +  version = "0.1.0";
> +  hash = "sha256-25Suo8qjZjnZ2txsgLLokidZFZEYo7sjBL2ELYL87/Q=";
> +  meta = {
> +    description = "A dark theme for Lapce";

```suggestion
    description = "Dark theme for Lapce";
```
