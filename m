From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: add support for amshan
Date: Sun, 12 Jan 2025 23:41:56 +0000
Message-ID: <355055.rc1912567943@nixpkgs.nixlore.dev>
In-Reply-To: <355055.r2545555700@nixpkgs.nixlore.dev>
References: <355055@nixpkgs.nixlore.dev> <355055.r2545555700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355055#discussion_r1912567943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/amshan-homeassistant/package.nix b/pkgs/servers/home-assistant/custom-components/amshan-homeassistant/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "toreamun";
> +    repo = "amshan-homeassistant";
> +    tag = version;
> +    hash = "sha256-L7TGdUjDvIRP9dHIkng9GYwilmRzhGbUK6ivx8PVtQ4=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
