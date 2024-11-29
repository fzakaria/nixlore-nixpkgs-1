From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 18:29:05 +0000
Message-ID: <359918.c2508279925@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2508279925
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @adrian-gierakowski! Let me see!

> The Kotlin code is used only to download repo manifests and generate [xml](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/stable/add-ons-addon-google-apis-google-10.xml) and [nix](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/stable/default.nix) files in [this directory](https://github.com/tadfisher/android-nixpkgs/tree/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels).

why do we need both XML files and NIX files? one should be enough, right? Apparently you are familiar with both of these solutions, where I am not! what other architectural difference they have and what are the trade-offs?
