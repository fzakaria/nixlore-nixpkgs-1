From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-grab: init at 0.3.0
Date: Wed, 30 Oct 2024 20:32:46 +0000
Message-ID: <346658.rc1823353970@nixpkgs.nixlore.dev>
In-Reply-To: <346658.rc1819905941@nixpkgs.nixlore.dev>
References: <346658@nixpkgs.nixlore.dev> <346658.rc1819905941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346658#discussion_r1823353970
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grip-grab/package.nix b/pkgs/by-name/gr/grip-grab/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cargoHash = "sha256-NEoZYdZEhT4gPMm9fUn3WbFPIcjVhLLFxEvbQxVHV+k=";
> +
> +  meta = {
> +    description = "Fast, more lightweight ripgrep alternative for daily use cases";
> +    homepage = "https://github.com/alexpasmantier/grip-grab";
> +    changelog = "https://github.com/alexpasmantier/grip-grab/releases";
> +    license = lib.licenses.unlicense;

I didn't double checked it. Fixed
