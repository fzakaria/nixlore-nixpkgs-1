From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 08:06:01 +0000
Message-ID: <330477.c2254385888@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254385888
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm very peculiar ... The `gnuradio3_8` builds failed for me on x86_64-linux. Also `gnuradio3_9` builds failed, but in a slightly different manner.

I pushed a few more commits for to these attributes. If @tie you'd be kind enough to run a `nixpkgs-review` again for these commits it'd be great, I can cc you when ofborg finished evaluation, so it won't take too much resources from you like before.
