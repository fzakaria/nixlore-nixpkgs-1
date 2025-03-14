From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: use fetchCargoVendor & 1.6.848 -> 2.0.60
Date: Fri, 14 Mar 2025 09:00:42 +0000
Message-ID: <387434.c2724051859@nixpkgs.nixlore.dev>
In-Reply-To: <387434@nixpkgs.nixlore.dev>
References: <387434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387434#issuecomment-2724051859
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. are you sure 2.x is a stable release?

I had a look at the upstream changelog. It is an unreadable mess, with 50% of entries just dependabot updates..

Since the 'latest' Github release still points to a 1.6.x version, and the last published release notes are also for 1.6.x ([1](https://discourse.chef.io/t/chef-habitat-1-6-1243-released/23646)), I would think 2.x is a development version.
