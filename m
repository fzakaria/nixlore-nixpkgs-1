From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 14 Aug 2024 08:29:29 +0000
Message-ID: <309911.c2288155817@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#issuecomment-2288155817
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this also the correct issue to follow for support of `systemctl soft-reboot` even in non nixos-rebuild related use cases? I've been using `systemctl switch-root` for switching into different non-nixos installations on the fly but since 24.05 that has been broken. I've been able to continue using them by switching to 23.11 configuration first and then switch-rooting, but would prefer not having to do that. 

Based on the answer from @ElvishJerricco [here](https://www.reddit.com/r/NixOS/comments/184nvl5/systemctl_softreboot_is_not_working/) my assumption is that this PR is the main branch of work for adding that support?
