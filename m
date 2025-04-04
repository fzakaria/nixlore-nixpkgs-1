From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-doc: fix build
Date: Fri, 04 Apr 2025 13:57:43 +0000
Message-ID: <395281.c2778807535@nixpkgs.nixlore.dev>
In-Reply-To: <395281@nixpkgs.nixlore.dev>
References: <395281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395281#issuecomment-2778807535
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use attribute names (or attribute paths) in the commit messages and PR titles, so I corrected that on squash-merge.  Apart from people, the CI here also relies on that and failed test the build because of it.
