From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pdftms: init at 0-unstable-2025-02-14
Date: Sat, 15 Mar 2025 09:53:54 +0000
Message-ID: <382059.rc1996704744@nixpkgs.nixlore.dev>
In-Reply-To: <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev> <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059#discussion_r1996704744
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    install -Dm755 build/pdftms -t $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "PDF TUI Managment System";
> +    homepage = "https://github.com/pingponghero12/pdftms";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    maintainers = [ lib.maintainers.pingponghero12 ];
```
And you need to add yourself to maintainer-list.nix :)
