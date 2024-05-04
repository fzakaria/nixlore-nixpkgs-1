From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.2.2 -> 2.3.0
Date: Sat, 04 May 2024 00:40:21 +0000
Message-ID: <306749.r2039172538@nixpkgs.nixlore.dev>
In-Reply-To: <306749@nixpkgs.nixlore.dev>
References: <306749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306749#pullrequestreview-2039172538
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/NixOS/nixpkgs/blob/63cde8555ac9b2b4da8fff60c84e556df6adbe91/pkgs/development/python-modules/torchaudio/bin.nix#L32-L46

These codes works on linux only. Could you add `lib.optionals stdenv.isLinux` like https://github.com/GaetanLepage/nixpkgs/pull/2/files ?
