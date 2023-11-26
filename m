From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: no longer broken on Darwin
Date: Sun, 26 Nov 2023 08:29:48 +0000
Message-ID: <269607.rc1405353481@nixpkgs.nixlore.dev>
In-Reply-To: <269607.rc1404302304@nixpkgs.nixlore.dev>
References: <269607@nixpkgs.nixlore.dev> <269607.rc1404302304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269607#discussion_r1405353481
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
> @@ -86,6 +86,5 @@ python3.pkgs.buildPythonApplication rec {
>      homepage = "http://lostpackets.de/khal/";
>      license = licenses.mit;
>      maintainers = with maintainers; [ gebner ];

Since we are using buildPythonApplication, the platforms should be set implicitly.
