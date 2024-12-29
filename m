From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Sun, 29 Dec 2024 23:55:56 +0000
Message-ID: <368091.c2564870953@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2564870953
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> c207a2becd4d89c5ffbadaed40e74bc6d64e128b is the first bad commit

It's an automatic merge.  I retested again that it really fails on this commit and succeeds on both parents.

I don't really feel closer to the real source of the issue, but maybe someone else will have an idea.
