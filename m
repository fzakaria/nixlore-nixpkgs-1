From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Tue, 26 Dec 2023 12:59:33 +0000
Message-ID: <269415.c1869530578@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1869530578
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As previously stated I've already confirmed that ffmpeg 6.1 works with libplacebo 6.338.1 by cherry picking some commits from the related pr.
But I understand that in order to be 100% sure I should build the package directly from this pr.
Since the last rebase this branch contains the commits updating ffmpeg to version 6.1 and because of that I already started building ffmpeg_6-full to see if it still works as I previously saw. 
It will take some time as it's building a little bit more than 500 packages some of which are kinda big (e.g. llvm and clang).
