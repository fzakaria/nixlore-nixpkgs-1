From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build
Date: Sat, 06 Jul 2024 19:25:42 +0000
Message-ID: <325059.c2211893757@nixpkgs.nixlore.dev>
In-Reply-To: <325059@nixpkgs.nixlore.dev>
References: <325059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325059#issuecomment-2211893757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I browsed around introduction of this and haven't found any mention why static linkage.  So perhaps there's no real reason for that and this PR will be just fine.
