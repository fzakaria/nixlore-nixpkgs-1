From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_thunderbird-bin-unwrapped:_115.13.0_=E2=86=92_1?= =?utf-8?q?28.1.0esr?=
Date: Sat, 24 Aug 2024 07:27:19 +0000
Message-ID: <336105.rc1729789465@nixpkgs.nixlore.dev>
In-Reply-To: <336105.patch.88ca9cc9ad4b@nixpkgs.nixlore.dev>
References: <336105@nixpkgs.nixlore.dev> <336105.patch.88ca9cc9ad4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336105#discussion_r1729789465
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -203,6 +203,7 @@ stdenv.mkDerivation {
>      channel = "release";
>      basePath = "pkgs/applications/networking/mailreaders/thunderbird-bin";
>      baseUrl = "http://archive.mozilla.org/pub/thunderbird/releases/";
> +    versionPrefix = "esr";

This also needs to be fixed.
