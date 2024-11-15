From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler 2.5.16 -> 2.5.22 breaks nixosTests.gitlab
Date: Fri, 15 Nov 2024 07:11:55 +0000
Message-ID: <353632.c2478107820@nixpkgs.nixlore.dev>
In-Reply-To: <353632@nixpkgs.nixlore.dev>
References: <353632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353632#issuecomment-2478107820
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I've seen the lock file of gitlab was created using bundler 2.5.16, or its locked to that version. Maybe if we re-generate it it'll fix the test as well?
