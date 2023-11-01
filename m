From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:12:42 +0000
Message-ID: <264593.rc1378933635@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378289173@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378289173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378933635
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
> @@ -5,36 +5,30 @@
> [...]
> -    # seems flaky
> +    # seems flaky?
>      "--skip=algorithm::kalman::peer::tests::test_offset_steering_and_measurements"
>      # needs networking
>      "--skip=hwtimestamp::tests::get_hwtimestamp"
>    ];
>  
>    postInstall = ''

The test programs were removed. I will take a look at the manpages.
