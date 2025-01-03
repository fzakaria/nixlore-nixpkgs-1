From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Fri, 03 Jan 2025 08:46:22 +0000
Message-ID: <368177.c2568867745@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2568867745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, from perspective of `staging*` I think it's OK to merge basically anytime into `master`.  (and ideally resolve conflicts in `staging*` immediately / rerun script or something)  Some conflicts will be there surely, as I see this line is directly next to the hash line, so any updates... and that includes open PRs.  But none of that sounds bad to me.  (I think you got a similar answer on the staging chat immediately, but for the record.)
