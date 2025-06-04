From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 17:46:19 +0000
Message-ID: <413937.c2940876223@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940876223
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday someone discovered that the second set of options in my comment above is less of a hit on performance: https://github.com/tauri-apps/tauri/issues/10702#issuecomment-2934968558

I don't know how to test that though. All I know is that both fix the issue for me and as `gg` doesn't have any animations it's fine for me.
