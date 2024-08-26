From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Mon, 26 Aug 2024 16:30:06 +0000
Message-ID: <324911.rc1731497724@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1731497724
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md

I still feel kind of iffy with the release notes formatting. Here's a rendered image:
![RN](https://github.com/user-attachments/assets/22c4e7d5-567a-4617-9a33-a8f1cbbec18e)

Any thoughts? I'd like to make it clear that 4.16 will be deprecated days after 24.11 releases, but adding more `::: {.note}` sections feels too busy.
