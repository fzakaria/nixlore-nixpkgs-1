From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6: 6.6.3 -> 6.7.0
Date: Wed, 17 Apr 2024 12:26:17 +0000
Message-ID: <300933.c2061142787@nixpkgs.nixlore.dev>
In-Reply-To: <300933@nixpkgs.nixlore.dev>
References: <300933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300933#issuecomment-2061142787
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've started having issues with Telegram and Prism Launcher in [this commit range](https://github.com/NixOS/nixpkgs/compare/a0c9e3aee1000ac2bfb0e5b98c94c946a5d180a9...2fd19c8be2551a61c1ddc3d9f86d748f4db94f00) and this PR jumps out as a potential offender. My system is running GNOME + Wayland, on Telegram I can't see the media viewer window anymore when clicking on an image and in Prism Launcher I can't see the window for editing an instance. In both cases Alt + Tab shows a transparent window for those screens, but switching to it does not do anything. Downgrading to the older nixpkgs-unstable revision resolves the issue.

Please let me know how can I help debug this further.
