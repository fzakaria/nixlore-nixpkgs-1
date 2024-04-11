From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 07:25:45 +0000
Message-ID: <303193.c2049083273@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2049083273
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the best approach will be to simply split the commit?  First remove the old stuff and only after that add the new one?  That way I don't think the two would ever exist at once.
