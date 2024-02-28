From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 13:27:14 +0000
Message-ID: <287908.rc1505964052@nixpkgs.nixlore.dev>
In-Reply-To: <287908.patch.77f13af49bd9@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.patch.77f13af49bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1505964052
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/sillytavern.desktop b/pkgs/by-name/si/sillytavern/sillytavern.desktop
> @@ -0,0 +1,9 @@
> [...]
> +Type=Application
> +Icon=sillytavern
> +Name=SillyTavern
> +Exec=sillytavern
> +Terminal=true
> +Hidden=false
> +Categories=Education
> +Comment="Multy-API LLM frontend"

"Multy" is a misspelling of "Multi". Though I would just match what you've put for the package description above.

```suggestion
Comment="LLM Frontend for Power Users"
```
