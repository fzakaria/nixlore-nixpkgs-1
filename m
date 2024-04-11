From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 07:29:51 +0000
Message-ID: <303193.c2049095077@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2049095077
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd update the patchset in the way that you regenerate as usual but then you do `git add -p` with skipping the initial change and accepting all the rest.
