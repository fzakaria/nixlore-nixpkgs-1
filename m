From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] deemix: init at 4.3.0
Date: Sat, 09 Aug 2025 21:41:33 +0000
Message-ID: <377354.rc2264990423@nixpkgs.nixlore.dev>
In-Reply-To: <377354@nixpkgs.nixlore.dev>
References: <377354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377354#discussion_r2264990423
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deemix/package.nix b/pkgs/by-name/de/deemix/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    #!${runtimeShell}
> +    exec ${nodejs}/bin/node $out/webui/dist/main.js
> +    EOF
> +    chmod +x $out/bin/deemix
> +  '';
> +
> +  meta = {
> +    description = "Deemix is a tool that facilitates downloading music from Deezer";

```suggestion
    description = "Tool that facilitates downloading music from Deezer";
```
Not start with the package name
