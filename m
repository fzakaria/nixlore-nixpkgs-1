From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong Framework Revision build date on Flutter
Date: Sun, 02 Mar 2025 12:03:09 +0000
Message-ID: <294375.c2692698793@nixpkgs.nixlore.dev>
In-Reply-To: <294375@nixpkgs.nixlore.dev>
References: <294375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294375#issuecomment-2692698793
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to run android emulation for flutter projects?
I noticed your android-sdk lives in `/home/anifyuli/.android/sdk` and not in nix store.

Nix build environment sandbox does not allow time information inside for the sake of reproducibility.
