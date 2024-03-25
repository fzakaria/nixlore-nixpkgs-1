From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libadwaita
Date: Mon, 25 Mar 2024 15:41:05 +0000
Message-ID: <298884.c2018307680@nixpkgs.nixlore.dev>
In-Reply-To: <298884@nixpkgs.nixlore.dev>
References: <298884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298884#issuecomment-2018307680
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot assist you with build failures with software versions that aren't in any nixpkgs channels. The above pointer should help resolve your problem for any local overrides you may happen to have.

`libadwaita` 1.5.beta was only included in the gnome 46 PR, which doesn't align with the commit listed in your build info either (9af9c1c87ed3e3ed271934cb896e0cdd33dae212).
