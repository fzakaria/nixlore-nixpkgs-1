From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-grab: init at 0.3.0
Date: Mon, 07 Oct 2024 19:24:47 +0000
Message-ID: <346658.rc1790759754@nixpkgs.nixlore.dev>
In-Reply-To: <346658.patch.c933df874ca0@nixpkgs.nixlore.dev>
References: <346658@nixpkgs.nixlore.dev> <346658.patch.c933df874ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346658#discussion_r1790759754
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grip-grab/package.nix b/pkgs/by-name/gr/grip-grab/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    description = "Fast, more lightweight ripgrep alternative for daily use cases";
> +    homepage = "https://github.com/alexpasmantier/grip-grab";
> +    changelog = "https://github.com/alexpasmantier/grip-grab/releases";
> +    license = lib.licenses.unlicense;
> +    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
> +    mainProgram = "grip-grap";

Shouldn't `mainProgram` be `gg` in this case?  
Unless it also provides `grip-grab` as the executable name
