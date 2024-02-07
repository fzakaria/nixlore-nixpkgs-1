From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: support blue_current component
Date: Wed, 07 Feb 2024 00:54:00 +0000
Message-ID: <286840.rc1480748404@nixpkgs.nixlore.dev>
In-Reply-To: <286840.patch.b39d11c4a438@nixpkgs.nixlore.dev>
References: <286840@nixpkgs.nixlore.dev> <286840.patch.b39d11c4a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286840#discussion_r1480748404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bluecurrent-api/default.nix b/pkgs/development/python-modules/bluecurrent-api/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  propagatedBuildInputs = [
> +    pytz
> +    websockets
> +  ];
> +
> +  pythonImportsCheck = [ "bluecurrent_api" ];
> +
> +  nativeCheckInputs = [

```suggestion
  nativeCheckInputs = [
  	pytest-asyncio
```
