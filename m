From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: add symlinks for compatability
Date: Sun, 23 Jun 2024 18:54:00 +0000
Message-ID: <317032.c2185269333@nixpkgs.nixlore.dev>
In-Reply-To: <317032@nixpkgs.nixlore.dev>
References: <317032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317032#issuecomment-2185269333
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I am able to boot into a generation that is built from this PR.

I can also still boot into `nixos-unstable` (a71e967) with an overlay mimicing what this PR does.
