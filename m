From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Tue, 02 Apr 2024 18:14:51 +0000
Message-ID: <271067.c2032733148@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-2032733148
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those of us that are still on nixos stable (23.11) and therefore do not have `systemd-tmpfiles-resetup.service` and `sysinit-reactivation.target`. Is there anyway to ensure that my own systemd service is run before the tmpfiles rules are updated during a normal rebuild switch (i.e.,  not just at boot time)?
