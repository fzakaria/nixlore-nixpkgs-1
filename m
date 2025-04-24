From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: fix - disable auto update
Date: Thu, 24 Apr 2025 08:43:26 +0000
Message-ID: <401264.c2826825973@nixpkgs.nixlore.dev>
In-Reply-To: <401264@nixpkgs.nixlore.dev>
References: <401264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401264#issuecomment-2826825973
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not work with versions 4.0.640 and prob newer, they turned up there js minification level or something. I'm using `sed -i "s/[^=]*\.auto_update_disabled/true/" $out/resources/app/build/main/main-entry-*.mjs"` instead.
