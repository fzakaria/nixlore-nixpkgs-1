From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:04:06 +0000
Message-ID: <336097.rc1725355344@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725355344
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/Lucas3oo/eclipse-theme/default.nix b/pkgs/applications/editors/lapce/plugins/Lucas3oo/eclipse-theme/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "Lucas3oo";
> +  name = "eclipse-theme";
> +  version = "0.0.3";
> +  hash = "sha256-/CIXzGoudKs2fEumzBLlSppCx4edy42p0dQqm7I3ltc=";
> +  meta = {
> +    description = "Lapce theme similar to Eclipse light. Theme name: 'Eclipse Light'.";

```suggestion
    description = "Lapce theme similar to Eclipse light. Theme name: 'Eclipse Light'";
```
