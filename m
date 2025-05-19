From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-control: init at 6.11.6
Date: Mon, 19 May 2025 09:32:23 +0000
Message-ID: <408413.rc2095283650@nixpkgs.nixlore.dev>
In-Reply-To: <408413.patch.c399ae314493@nixpkgs.nixlore.dev>
References: <408413@nixpkgs.nixlore.dev> <408413.patch.c399ae314493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408413#discussion_r2095283650
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    bash
> +    gtk3
> +  ];
> +
> +  # dbus is called by pydbus. pipewire is unused (it uses pactl, which goes through pulse compatibility layer of pipewire).

```suggestion
  # Check src/utils/dependencies.py
```
