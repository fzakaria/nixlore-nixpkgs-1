From: "nagyv" <nagyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-media-player: qtwebengine-5.15.18 does not build on aarch64-darwin
Date: Fri, 28 Mar 2025 07:57:12 +0000
Message-ID: <392290.c2760482111@nixpkgs.nixlore.dev>
In-Reply-To: <392290@nixpkgs.nixlore.dev>
References: <392290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392290#issuecomment-2760482111
X-GitHub-Login: nagyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked `nix shell nixpkgs/master#jellyfin-media-player` runs to completion without errors:

```
nagyv@MacBookPro:~/ > nix shell nixpkgs/master#jellyfin-media-player
nagyv@MacBookPro:~/ > echo $?
0
```

I think, we can close the issue.
