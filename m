From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: init at 0.4.0
Date: Thu, 15 May 2025 21:49:05 +0000
Message-ID: <407462.rc2092006187@nixpkgs.nixlore.dev>
In-Reply-To: <407462.rc2091987840@nixpkgs.nixlore.dev>
References: <407462@nixpkgs.nixlore.dev> <407462.rc2091987840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407462#discussion_r2092006187
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oniux/package.nix b/pkgs/by-name/on/oniux/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    maintainers = with maintainers; [ tnias ];
> +    platforms = platforms.linux;
> +    license = with licenses; [
> +      asl20
> +      mit
> +    ];
> +    mainProgram = "oniux";
> +  };

done
