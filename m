From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hterm: init at 0.8.9
Date: Thu, 30 May 2024 20:47:28 +0000
Message-ID: <315966.rc1621412217@nixpkgs.nixlore.dev>
In-Reply-To: <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
References: <315966@nixpkgs.nixlore.dev> <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315966#discussion_r1621412217
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      license = licenses.unfree;
> +      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +      platforms = [ "x86_64-linux" "i686-linux" ];
> +      maintainers = with maintainers; [ zebreus ];
> +      mainProgram = "hterm";
> +    };
> +
> +    passthru = {

usually passthru comes before meta
