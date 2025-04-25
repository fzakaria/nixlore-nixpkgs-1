From: "dubyatp" <dubyatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat: `Source locally installed gems is ignoring because it is missing extensions`
Date: Fri, 25 Apr 2025 13:35:48 +0000
Message-ID: <400243.c2830457182@nixpkgs.nixlore.dev>
In-Reply-To: <400243@nixpkgs.nixlore.dev>
References: <400243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400243#issuecomment-2830457182
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this as well after updating my flake to the latest nixos-unstable -- seems to be an effect of ruby being updated to 3.4.3

https://github.com/NixOS/nixpkgs/commit/fb4390604f89825e423bd82c9e3d60b2ae1c7e08 https://github.com/NixOS/nixpkgs/pull/398804
