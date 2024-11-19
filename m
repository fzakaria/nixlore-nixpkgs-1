From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-timer: init at 1.1.1
Date: Tue, 19 Nov 2024 10:58:39 +0000
Message-ID: <357092.rc1848124147@nixpkgs.nixlore.dev>
In-Reply-To: <357092.patch.6a9900c19feb@nixpkgs.nixlore.dev>
References: <357092@nixpkgs.nixlore.dev> <357092.patch.6a9900c19feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357092#discussion_r1848124147
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Timer app with seamless GNOME integration";
> +    homepage = "https://github.com/efogdev/mpris-timer";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ stunkymonkey ];
> +    mainProgram = "mpris-timer";
> +  };

```suggestion
  meta = {
    description = "Timer app with seamless GNOME integration";
    homepage = "https://github.com/efogdev/mpris-timer";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      stunkymonkey
      getchoo
    ];
    mainProgram = "mpris-timer";
  };
```
Another nitpick. And feel free to add me to the maintainers list as well :)
