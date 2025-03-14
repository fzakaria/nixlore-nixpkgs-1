From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.sleep_as_android: init at 2.3.2
Date: Fri, 14 Mar 2025 12:39:13 +0000
Message-ID: <389793.rc1995481846@nixpkgs.nixlore.dev>
In-Reply-To: <389793.patch.1d1b64cfb141@nixpkgs.nixlore.dev>
References: <389793@nixpkgs.nixlore.dev> <389793.patch.1d1b64cfb141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389793#discussion_r1995481846
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # See https://github.com/home-assistant/developers.home-assistant/blob/ae84fbf6bf2bfcd978397c5db6850b1aca1b87a4/blog/2022-06-07-dataflow-constants-deprecation.md
> +    #  AttributeError: module 'homeassistant.data_entry_flow' has no attribute 'RESULT_TYPE_FORM'
> +    "tests/functional/test_config_flow.py"
> +    "test_options_flow"
> +
> +    # Likely fails due to --asyncio-mode=auto
> +    #  TypeError: object MagicMock can't be used in 'await' expression
> +    "test_async_setup_entry"

Again, I wonder where `pytest-asyncio` is supposed to be coming from
