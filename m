From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfsprogs: 0-unstable-2024-09-27 -> 0.2.0
Date: Thu, 21 Nov 2024 17:20:34 +0000
Message-ID: <354191.c2491835736@nixpkgs.nixlore.dev>
In-Reply-To: <354191@nixpkgs.nixlore.dev>
References: <354191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354191#issuecomment-2491835736
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the malformed version being compiled into the program as pointed out in the review comment.
I also added some checks to test if each tool can output the correct version.
