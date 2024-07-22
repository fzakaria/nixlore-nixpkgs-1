From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 12:06:59 +0000
Message-ID: <329121.rc1686442998@nixpkgs.nixlore.dev>
In-Reply-To: <329121.patch.9205db197e51@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev> <329121.patch.9205db197e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121#discussion_r1686442998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pythonRemoveDeps = true;
> +
> +  dependencies = [
> +    aiohttp
> +    bcrypt
> +    freezegun
> +    pytest

We should probably move pytest to buildInputs like in other pytest plugins.
