From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] Build failure: ffmpeg_7-full
Date: Sat, 24 Aug 2024 15:24:23 +0000
Message-ID: <335351.c2308429774@nixpkgs.nixlore.dev>
In-Reply-To: <335351@nixpkgs.nixlore.dev>
References: <335351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335351#issuecomment-2308429774
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We know the cause (it's already fixed on unstable), we're just deliberating whether we should bother to backport because it was broken on 24.05 from the beginning.

Given @jopejoe1 appears to have the same opinion as me, I don't think we will.
