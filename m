From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 12 Jun 2025 00:14:35 +0000
Message-ID: <415996.c2964598797@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-2964598797
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tbb_2021_13` addition looks fine to me. The `nixpkgs-vet` check about that can be ignored I think.

EDIT: I don't have much advice about Blender but it's possible the segfaults might be due to TBB. I know that on MacOS there were issues with certain TBB versions when we were testing the BLAKE3 packages (that didn't exist with the homebrew TBB, so could have been related to our patches). I didn't see any issues on Linux though but still. If you're able to try a different version of TBB than `tbb_2021_13` that might be something to investigate.
