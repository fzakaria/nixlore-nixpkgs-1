From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powersploit: init at 3.0.0-unstable-2020-08-22
Date: Sun, 21 Jan 2024 20:37:09 +0000
Message-ID: <279790.rc1461110383@nixpkgs.nixlore.dev>
In-Reply-To: <279790.rc1460957613@nixpkgs.nixlore.dev>
References: <279790@nixpkgs.nixlore.dev> <279790.rc1460957613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279790#discussion_r1461110383
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/PowerShellMafia/PowerSploit/releases/";
> +    description = "A PowerShell Post-Exploitation Framework";
> +    maintainers = with maintainers; [ shard7 ];
> +    platforms = platforms.all;
> +    sourceProvenance = with sourceTypes; [ fromSource ];
> +    license = with licenses; [ bsd3 ];
> +  };

@AndersonTorres nope, no mainProgram, this only produces an output in `share` which is a list of powershell scripts that you can import as a powershell module.
