From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.6.3.0 -> 0.6.4.0
Date: Sat, 23 Dec 2023 12:40:10 +0000
Message-ID: <276287.rc1435592020@nixpkgs.nixlore.dev>
In-Reply-To: <276287.rc1435587577@nixpkgs.nixlore.dev>
References: <276287@nixpkgs.nixlore.dev> <276287.rc1435587577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276287#discussion_r1435592020
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
> @@ -76,6 +76,8 @@ buildDotnetModule rec {
>      "OpenTabletDriver.Tests.ConfigurationTest.Configurations_DeviceIdentifier_IsNotConflicting"
>      # Depends on processor load
>      "OpenTabletDriver.Tests.TimerTests.TimerAccuracy"
> +    # Can't find Configurations directory
> +    "OpenTabletDriver.Tests.ConfigurationTest.Configurations_Verify_Configs_With_Schema"

I think disabling the test is fine, the NixOS tests are more important anyway.
