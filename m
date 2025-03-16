From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open: driver won't start after update `570.124.04`
Date: Sun, 16 Mar 2025 20:10:46 +0000
Message-ID: <387592.c2727626281@nixpkgs.nixlore.dev>
In-Reply-To: <387592@nixpkgs.nixlore.dev>
References: <387592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387592#issuecomment-2727626281
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LachCrafter Can you say which driver and which kernel did you use? I tried both nvidia `stable` and `latest` with most recent `pkgs.linuxPackages_6_12` (which is `6.12.19`) and `pkgs.linuxPackages_6_13` (which is `6.13.7`) from nix "unstable" branch, and still getting this error.
