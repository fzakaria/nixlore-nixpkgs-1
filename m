From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.sleep_as_android: init at 2.3.2
Date: Fri, 14 Mar 2025 12:35:56 +0000
Message-ID: <389793.rc1995476964@nixpkgs.nixlore.dev>
In-Reply-To: <389793.patch.1d1b64cfb141@nixpkgs.nixlore.dev>
References: <389793@nixpkgs.nixlore.dev> <389793.patch.1d1b64cfb141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389793#discussion_r1995476964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-homeassistant-custom-component
> +    aiohttp-cors
> +    paho-mqtt
> +    # This is specified in the repos requirements.txt, but it breaks the build
> +    # Given that it's about git, we should be able to ignore it
> +    # pre-commit

Yeah, a pretty common dev dependency, feel free to drop the comment entirely.

```suggestion
```
