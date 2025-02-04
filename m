From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opensnitch runtime error due to Python package not currently in nixpkg repo
Date: Tue, 04 Feb 2025 07:04:55 +0000
Message-ID: <350923.c2633048719@nixpkgs.nixlore.dev>
In-Reply-To: <350923@nixpkgs.nixlore.dev>
References: <350923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350923#issuecomment-2633048719
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dietr1ch You can tell whether `nixos-unstable` has caught up or not using this tool: https://nixpk.gs/pr-tracker.html?pr=372352. It has caught up, you likely need to run `nix flake update` (or update the channel if you're not using flakes) and then rebuild your system to pull the latest `nixos-unstable`.
