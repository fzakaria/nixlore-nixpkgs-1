From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmi: 0.14.0-unstable-2024-08-06 -> 0.14.0-unstable-2024-09-04
Date: Mon, 16 Sep 2024 13:16:22 +0000
Message-ID: <342209.c2352893067@nixpkgs.nixlore.dev>
In-Reply-To: <342209@nixpkgs.nixlore.dev>
References: <342209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342209#issuecomment-2352893067
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reservations about merging update commits without proper testing, especially when a committer overrides the maintainers of the package after just a few hours, and the package has no automated testing. This is exactly why people think `unstable` means `untested`.
