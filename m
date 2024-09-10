From: "callumio" <callumio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] when-cli: init at 0.4.0
Date: Tue, 10 Sep 2024 08:46:34 +0000
Message-ID: <340949.rc1751536046@nixpkgs.nixlore.dev>
In-Reply-To: <340949.patch.e7d5c84166f9@nixpkgs.nixlore.dev>
References: <340949@nixpkgs.nixlore.dev> <340949.patch.e7d5c84166f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340949#discussion_r1751536046
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/when-cli/package.nix b/pkgs/by-name/wh/when-cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  cargoHash = "sha256-9emY0yhAKVzuk1Tlzi0kW8oR9jRqLdg8wbTcJMBrxMw=";
> +
> +  meta = {
> +    description = "Command line tool for converting between timezones";
> +    homepage = "https://github.com/mitsuhiko/when";
> +    mainProgram = "when";
> +    licenses = lib.licenses.asl20;

```suggestion
    license = lib.licenses.asl20;
```
Should this not be `license`, as opposed to `licenses`?
