From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: init at 6.6.7
Date: Fri, 01 Nov 2024 18:33:41 +0000
Message-ID: <285606.rc1826167078@nixpkgs.nixlore.dev>
In-Reply-To: <285606.patch.bc93e48b3763@nixpkgs.nixlore.dev>
References: <285606@nixpkgs.nixlore.dev> <285606.patch.bc93e48b3763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285606#discussion_r1826167078
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcptrace/package.nix b/pkgs/by-name/tc/tcptrace/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [ libpcap ];
> +  makeFlags = [
> +    "BINDIR=${placeholder "out"}/bin"
> +    "MANDIR=${placeholder "man"}/share/man"
> +  ];
> +
> +  meta = {
> +    description = "a tool for analysis of TCP dump files";

```suggestion
    description = "Tool for analysis of TCP dump files";
```
