From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcommits: init at 0.18.0
Date: Tue, 12 Nov 2024 20:45:20 +0000
Message-ID: <352734.rc1838748711@nixpkgs.nixlore.dev>
In-Reply-To: <352734.rc1838521880@nixpkgs.nixlore.dev>
References: <352734@nixpkgs.nixlore.dev> <352734.rc1838521880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352734#discussion_r1838748711
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lolcommits/lolcommits.gemspec b/pkgs/by-name/lo/lolcommits/lolcommits.gemspec

Required for the build script to work. The [Gemfile](https://github.com/lolcommits/lolcommits/blob/main/Gemfile#L4) depends on the [gemspec](https://github.com/lolcommits/lolcommits/blob/main/lolcommits.gemspec#L2), which depends on `lib/version.rb`. Yes, it's not optimal that this has to be in tree, but what can we do, really?
