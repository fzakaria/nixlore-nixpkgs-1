From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 15:13:37 +0000
Message-ID: <333700.rc1712661120@nixpkgs.nixlore.dev>
In-Reply-To: <333700.r2231462597@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.r2231462597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712661120
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsie/default.nix b/pkgs/applications/networking/instant-messengers/whatsie/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/keshavbhatt/whatsie";
> +    description = "Feature rich WhatsApp Client for Desktop Linux";
> +    mainProgram = "whatsie";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ajgon ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/keshavbhatt/whatsie";
    description = "Feature rich WhatsApp Client for Desktop Linux";
    license = lib.licenses.mit;
    mainProgram = "whatsie";
    maintainers = with lib.maintainers; [ ajgon ];
    platforms = [ "x86_64-linux" ];
  };
```
