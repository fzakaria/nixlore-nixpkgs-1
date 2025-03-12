From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: drop SDL dependency
Date: Wed, 12 Mar 2025 02:13:45 +0000
Message-ID: <389124.c2716212596@nixpkgs.nixlore.dev>
In-Reply-To: <389124@nixpkgs.nixlore.dev>
References: <389124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389124#issuecomment-2716212596
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally packaged it for the demos, the library is just the supporting machinery for those. Although, it is true that qrtest is more useful than the camera integrations, and qrtest is installed in a way unaffected by this PR.

Apparently ffmpeg has videofilter quirc, which tries to add QR-code content from the video to video metadata? No idea how to use that.
