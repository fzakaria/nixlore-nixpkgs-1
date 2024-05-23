From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plattenalbum: 1.11.0 -> 2.1.0; renamed from mpdevil
Date: Thu, 23 May 2024 14:02:53 +0000
Message-ID: <313623.rc1611759726@nixpkgs.nixlore.dev>
In-Reply-To: <313623.patch.457fb33869bb@nixpkgs.nixlore.dev>
References: <313623@nixpkgs.nixlore.dev> <313623.patch.457fb33869bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313623#discussion_r1611759726
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plattenalbum/package.nix b/pkgs/by-name/pl/plattenalbum/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(''${gappsWrapperArgs[@]})
> +  '';
> +
> +  meta = {
> +    description = "A client for the Music Player Daemon (originally named mpdevil)";
> +    homepage = "https://github.com/SoongNoonien/plattenalbum";

You could add a changelog entry.

```suggestion
    homepage = "https://github.com/SoongNoonien/plattenalbum";
    changelog = "https://github.com/SoongNoonien/plattenalbum/releases/tag/v${version}";
```
