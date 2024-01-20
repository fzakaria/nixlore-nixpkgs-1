From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svndumpsanitizer: init at 2.0.7
Date: Sat, 20 Jan 2024 20:16:20 +0000
Message-ID: <282398.rc1460647146@nixpkgs.nixlore.dev>
In-Reply-To: <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev> <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398#discussion_r1460647146
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cp svndumpsanitizer $out/bin
> +  '';
> +  meta = with lib; {
> +    description = "Alternative to svndumpfilter that discovers which nodes should actually be kept";
> +    homepage = "https://miria.homelinuxserver.org/svndumpsanitizer";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [lafrenierejm];
> +    mainProgram = pname;

The name of the executable is not connected to the name of the package

```suggestion
    mainProgram = "svndumpsanitizer";
```
