From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: init at 1.13.0
Date: Thu, 07 Dec 2023 07:25:26 +0000
Message-ID: <262139.rc1418492809@nixpkgs.nixlore.dev>
In-Reply-To: <262139.patch.6af690aaf118@nixpkgs.nixlore.dev>
References: <262139@nixpkgs.nixlore.dev> <262139.patch.6af690aaf118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262139#discussion_r1418492809
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "opentelemetry-cpp";
> +  version = "1.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-telemetry";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "opentelemetry-cpp";
```
