From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sat, 19 Oct 2024 06:05:53 +0000
Message-ID: <342961.c2423590263@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2423590263
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw 2 failed builds, and 8 packages that couldn't build as a result of those, on x86_64-linux. `gnome-control-center` and `falkon` both failed to build, and that left the total unbuilt package list at: `nome-control-center gnome-control-center.debug kdePackages.falkon kdePackages.falkon.debug kdePackages.falkon.dev kdePackages.falkon.devto
ols phosh phosh-mobile-settings `
