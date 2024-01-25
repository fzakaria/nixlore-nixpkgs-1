From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python311Packages.levenshtein: fetch submodules
Date: Thu, 25 Jan 2024 10:11:47 +0000
Message-ID: <283726.c1909818278@nixpkgs.nixlore.dev>
In-Reply-To: <283726@nixpkgs.nixlore.dev>
References: <283726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283726#issuecomment-1909818278
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixpkgs `rapidfuzz-cpp` is kept in buildInputs, which enables us to seamlessly switch back to it when levenshtein catches up in the future.

I probably wouldn't do that, at least not this way.  But let's hear feedback from others.
