From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-23.11] hci/nix hotfix
Date: Thu, 07 Mar 2024 17:12:43 +0000
Message-ID: <294085.c1984031504@nixpkgs.nixlore.dev>
In-Reply-To: <294085@nixpkgs.nixlore.dev>
References: <294085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294085#issuecomment-1984031504
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to let users of the stable branch update to 0.10 at their own pace.

2.16 is actually safe for hercules-ci-agent on NixOS, so I've opened
- #294094

Maybe this could be made conditional, in the form of an extra package attribute that users can assign to `services.hercules-ci-agent.package`.
