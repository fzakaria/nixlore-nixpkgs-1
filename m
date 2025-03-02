From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvrescue: init at 24.07
Date: Sun, 02 Mar 2025 13:47:20 +0000
Message-ID: <386357.c2692741789@nixpkgs.nixlore.dev>
In-Reply-To: <386357@nixpkgs.nixlore.dev>
References: <386357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386357#issuecomment-2692741789
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR message previously included this text:
> Additionally, there is currently some confusion over versioning.
> - Upstream refers to versions as `yy.mm` in all places except git tags, which use `v0.yy.mm`, with a `0`. I am unsure what the canonical version number should be for Nixpkgs, and do not yet know how it may affect nix-update-script. I will try grepping Nixpkgs later for any precedent.
> - Also, what I believe to be the latest stable release, `24.07` – downloadable from the Homepage URL and complete with a changelog – has no git tag, unlike prior versions. I believe this is an error, and have opened an [upstream issue](https://github.com/mipops/dvrescue/issues/971) for it.

However, this has since been [resolved](https://github.com/mipops/dvrescue/issues/971). The current release is now tagged and does not include a `0` in the prefix.
