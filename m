From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Add pandapipbot
Date: Mon, 04 Nov 2024 09:15:35 +0000
Message-ID: <350640.c2454175153@nixpkgs.nixlore.dev>
In-Reply-To: <350640@nixpkgs.nixlore.dev>
References: <350640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350640#issuecomment-2454175153
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how appropriate this is, given that pandapipbot is (evidently) not a human. I think there is an expectation that maintainers listed should be human, but I'm curious for arguments to the contrary.

There are a couple reasons I'm doing it:

1. So that it can be added to the NixOS org and maintainers group, which has permission to change issue and PR labels. Normal accounts don't even have permission to modify labels on their own issues.
2. So that PRs it opens can have the 'by package maintainer' label (as I'll be running update scripts for my packages on a CRON job because r-ryantm takes too long to update for some of my packages).
