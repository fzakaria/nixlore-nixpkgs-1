From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Sat, 21 Jun 2025 08:09:33 +0000
Message-ID: <396195.c2993452568@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2993452568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They bumped soname, so most things using our `libxml2` that aren't built from source by us will have issues.  We might consider _adding_ older `libxml2` for these cases, though it might become rather complicated to juggle the versions.

EDIT: the references above are very often the same &ndash; patchelf attempt with `libxml2.so.2`
