From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not accept password
Date: Thu, 07 Mar 2024 20:26:47 +0000
Message-ID: <283135.c1984366311@nixpkgs.nixlore.dev>
In-Reply-To: <283135@nixpkgs.nixlore.dev>
References: <283135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283135#issuecomment-1984366311
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so setting `wayland.enable = false;` solves the problem, and as per the logs it seems that when using a custom theme in Wayland mode, it tries to login using a null (= `""`) user.
