From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] MATE 1.28
Date: Fri, 15 Mar 2024 03:55:33 +0000
Message-ID: <289062.c1998892708@nixpkgs.nixlore.dev>
In-Reply-To: <289062@nixpkgs.nixlore.dev>
References: <289062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289062#issuecomment-1998892708
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mate-wayland-session 1.28.3 [GitHub release](https://github.com/mate-desktop/mate-wayland-session/releases/tag/v1.28.3) was made 10 hours ago, I've verified that it uses an [existing tag](https://github.com/mate-desktop/mate-wayland-session/tags) or at least does not affect the source hash.

@ofborg test mate-wayland

> https://github.com/NixOS/nixpkgs/pull/289062#issuecomment-1997707465

I dropped the `withWrapper` option, I agree it looks ugly :sweat_drops:
