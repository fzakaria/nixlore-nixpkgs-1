From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.4.5 -> 0.5.1
Date: Tue, 11 Jun 2024 11:20:51 +0000
Message-ID: <318307.c2160494371@nixpkgs.nixlore.dev>
In-Reply-To: <318307@nixpkgs.nixlore.dev>
References: <318307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318307#issuecomment-2160494371
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage do you think it would be possible to see with upstream if we can change their systemd detection? Right now the feature of seeing systemd services doesn't work on NixOS, as [they use `/lib/systemd/systemd`](https://gitlab.com/mission-center-devs/mission-center/-/blob/01120f59dee3944b412c473ce0c199c603f71d8d/src/sys_info_v2/gatherer/src/platform/linux/services/mod.rs#L191) to see if the current system is running systemd.
