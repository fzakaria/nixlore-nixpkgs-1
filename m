From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ffmpeg-headless: uplift
Date: Fri, 22 Nov 2024 09:02:03 +0000
Message-ID: <354952.c2493244878@nixpkgs.nixlore.dev>
In-Reply-To: <354952@nixpkgs.nixlore.dev>
References: <354952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354952#issuecomment-2493244878
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added cuda-llvm which surprisingly *decreases* closure size.

I'd like to move ahead with this one now. Any objections to the 60.3965 MiB stand-alone and 6.1656 MiB composite closure size increase?
