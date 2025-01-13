From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 01:24:23 +0000
Message-ID: <373316.rc1912589260@nixpkgs.nixlore.dev>
In-Reply-To: <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1912589260
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      echo "${pname} smoke check passed"
> +    else
> +      echo "${pname} smoke check failed: expected '${version}', got '$extracted_version'"
> +      exit 1
> +    fi
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid nesting `with` expressions.
