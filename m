From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-env_--upgrade_replaces_a_package_being_upgraded_with_a_?= =?utf-8?q?different_one_instead_of_updating_it_(octave-8.3.0_=E2=86=92_oc?= =?utf-8?q?tave-8.3.0-zeromq-1.5.5)?=
Date: Thu, 04 Jan 2024 09:38:02 +0000
Message-ID: <267960.c1876786482@nixpkgs.nixlore.dev>
In-Reply-To: <267960@nixpkgs.nixlore.dev>
References: <267960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267960#issuecomment-1876786482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also unsure that @thufschmitt's observation is correct. From `nix show-derivation .\#octave.pkgs.zeromzq`:

```
      "name": "octave-8.4.0-zeromq-1.5.5",
      "nativeBuildInputs": "/nix/store/hwidn9m4lj57xxcb4fxrk8jpi9rvzxm2-octave-8.4.0 /nix/store/2p179bshqdvbjb1bh09rrb1w65rmz34c-write-required-octave-packages-hook /nix/store/1nvm1a9a9mlwyy7d0hapkzchxgjgpw19-pkg-
config-wrapper-0.29.2 /nix/store/rhnrb5pg54zf51jwf48yvhadgipiiivb-autoreconf-hook",",
      "outputs": "out",
      "packageName": "zeromq-1.5.5",
      "patchPhase": "",
      "patches": "",
      "pname": "zeromq",
```
