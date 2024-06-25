From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Tue, 25 Jun 2024 06:22:49 +0000
Message-ID: <321649.r2137441703@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#pullrequestreview-2137441703
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this not using something like `stdenvNoCC`? and it would be a good idea to add a `passthru.updateScript`, so bots like ryantm can automatically bump this.

And would be nice to get this moved to `pkgs/by-name`
