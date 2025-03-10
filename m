From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Mon, 10 Mar 2025 13:48:08 +0000
Message-ID: <388679.rc1987324123@nixpkgs.nixlore.dev>
In-Reply-To: <388679.patch.0593509a6f24@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.patch.0593509a6f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1987324123
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/waterfox/default.nix b/pkgs/applications/networking/browsers/waterfox/default.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A privacy-focused, multi-platform web browser";
> +    homepage = "https://www.waterfox.net/";
> +    license = licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ joyfulcat ];
> +  };

```suggestion
  meta =  {
    description = "Privacy-focused, multi-platform web browser";
    homepage = "https://www.waterfox.net/";
    license = lib.licenses.mpl20;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ joyfulcat ];
  };
```
