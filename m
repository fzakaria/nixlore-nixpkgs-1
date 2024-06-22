From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Sat, 22 Jun 2024 10:40:50 +0000
Message-ID: <319836.c2183975808@nixpkgs.nixlore.dev>
In-Reply-To: <319836@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#issuecomment-2183975808
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that this PR fixes the kernel headers issue. Nice work.

Thanks for the review!

> Maybe clean up the patch filenames a bit.

Got something in mind? The filenames come straight out of "git format-patch" (with numbers reset to 1 as half of these are going away in the 0.21.0 upgrade follow-up) as it's the kind of names I'm used to, but if you have a preference I'm open to anything
