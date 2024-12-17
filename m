From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Tue, 17 Dec 2024 13:31:30 +0000
Message-ID: <363932.rc1888524650@nixpkgs.nixlore.dev>
In-Reply-To: <363932.rc1885729424@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev> <363932.rc1885729424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#discussion_r1888524650
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -892,6 +892,7 @@ in {
>    rsyncd = handleTest ./rsyncd.nix {};
>    rsyslogd = handleTest ./rsyslogd.nix {};
>    rtorrent = handleTest ./rtorrent.nix {};
> +  rustls-libssl = handleTest ./rustls-libssl.nix {};

Good point. Ofborg ran the test successfully. 👍 
https://logs.ofborg.org/?key=nixos/nixpkgs.363932&attempt_id=c521ecbe-c990-45d8-9984-390fc7331ba3
