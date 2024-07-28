From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 28 Jul 2024 17:30:54 +0000
Message-ID: <324693.c2254589096@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2254589096
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, though I have also said I don't have a personal stake in AArch64 Xen, so I have no real interest in supporting it. If others have interest in Xen for ARM machines, they can maintain the ARM infrastructure themselves.

In other news, 4.19 is out tomorrow, and 4.19-rc4 already works with no changes to the generic builder. I'll be updating the PR again once it's out. This means 24.11 will ship with four Xen versions, though 4.16 will be dropped a few weeks after 24.11 launches, as it'll only be security-supported until mid-December.

Update: They're running late.
