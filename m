From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 08 Jun 2025 21:36:46 +0000
Message-ID: <412589.c2954287325@nixpkgs.nixlore.dev>
In-Reply-To: <412589@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954287325
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming because @davidsierradz is installing both `telescope-fzf-native-nvim` and `prettier` into a profile that's configured with `pathsToLink = [ "/" ]`. 

The profile generated for `environment.systemPackages` doesn't have `environment.pathsToLink = [ "/" ]` by default, so it's generally not an issue in the system profile.
