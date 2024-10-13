From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Runtimedep update for Ryujinx
Date: Sun, 13 Oct 2024 20:37:37 +0000
Message-ID: <346738.c2409116922@nixpkgs.nixlore.dev>
In-Reply-To: <346738@nixpkgs.nixlore.dev>
References: <346738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346738#issuecomment-2409116922
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would it be removed from nixpkgs?

It's possible it's not reproducing because fontconfig is enabled globally. which adds fontconfig to systemPackages. I don't have any machines without fontconfig and disabling it might break things, so it might be a pain to test.
