From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 07:21:50 +0000
Message-ID: <303193.c2049073884@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2049073884
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchpatch?  We just have the patch in nixpkgs as plain file.  So we could drop that commit easily from the patch, though there might be conflicts if they fix further CVEs, so it might become painful to maintain.

Or maybe you meant some construct run only by the people who update the glibc expression... yes that might work.
