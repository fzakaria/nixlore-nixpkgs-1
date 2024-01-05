From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 13:35:08 +0000
Message-ID: <278907.rc1442891584@nixpkgs.nixlore.dev>
In-Reply-To: <278907.r1805976914@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.r1805976914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1442891584
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ls -la
> +    mv redbean.com $out/bin/redbean.com
> +    bin="$out/bin/redbean.com"
> +    chmod 755 $bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiny fast portable webserver (in a zip executable) that runs on six operating systems, batteries included: Lua-scripting & SQLite embedded.";

Please use a smaller description and remove punctuation at the end. See https://nixos.org/manual/nixpkgs/stable/#var-meta-description for reference.

Following is a suggestion pulled from upstream:
```suggestion
    description = "A single-file distributable web server";
```
