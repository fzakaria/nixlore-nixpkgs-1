From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `hardware.sane.dsseries.enable` prompts for wrong package name for unfree predicate
Date: Wed, 10 Apr 2024 15:14:48 +0000
Message-ID: <303116.c2047828398@nixpkgs.nixlore.dev>
In-Reply-To: <303116@nixpkgs.nixlore.dev>
References: <303116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303116#issuecomment-2047828398
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For insecure packages, the version is correct, and should also stay there since only _some_ are insecure (hopefully). But for unfree packages, they rarely change between versions. So that seems fair to not have to update the version on every upgrade.
