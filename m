From: "cbleslie" <cbleslie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monitorcontrol: 4.1.0 -> 4.2.0
Date: Tue, 30 Jan 2024 14:13:50 +0000
Message-ID: <284221.rc1471298631@nixpkgs.nixlore.dev>
In-Reply-To: <284221.patch.4b1fbaa8f3e8@nixpkgs.nixlore.dev>
References: <284221@nixpkgs.nixlore.dev> <284221.patch.4b1fbaa8f3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284221#discussion_r1471298631
X-GitHub-Login: cbleslie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monitorcontrol/default.nix b/pkgs/applications/misc/monitorcontrol/default.nix
> @@ -1,19 +1,40 @@
> [...]
>    src = fetchurl {
>      url =
>        "https://github.com/MonitorControl/${pname}/releases/download/v${version}/MonitorControl.${version}.dmg";
> -    sha256 = "iaxM9j78Sq1EH5TCY240N+D5bG6quk2dZj8T7nt9ATo=";
> +    sha256 = "Q96uK6wVe1D2uLvWL+pFR6LcmrU7cgmr2Y5tPvvTDgI=";
>    };
>  
> -  nativeBuildInputs = [ undmg ];

For sanity's sake, might good to explain why we're not using `undmg` to unwrap the .app.
