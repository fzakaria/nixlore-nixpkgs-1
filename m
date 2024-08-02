From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Fri, 02 Aug 2024 18:31:11 +0000
Message-ID: <313995.rc1702188208@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1702179016@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1702179016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1702188208
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # doesn't work because there are not many soundcards in the
> +  # sandbox. See VM-test
> +  # pythonImportsCheck = [ "soundcard" ];
> +
> +  passthru.tests.vm-with-soundcard = testers.runNixOSTest ./test.nix;
> +
> +  meta = with lib; {
> +    description = "A Pure-Python Real-Time Audio Library";

it is copied from the [upstream project](https://github.com/bastibe/SoundCard) ...
