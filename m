From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.victoriametrics-metrics-datasource: 0.14.0 -> 0.16.0
Date: Tue, 17 Jun 2025 15:42:13 +0000
Message-ID: <411526.c2980880080@nixpkgs.nixlore.dev>
In-Reply-To: <411526@nixpkgs.nixlore.dev>
References: <411526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411526#issuecomment-2980880080
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably not best to backport to 24.11.

Is there a reason for that argue? 24.11 is still in maintenance mode so I don't see why we should backport to 25.05 but not to 24.11 whilst not being EOL (after that we should ofc no longer Backport).

Or do you mean we should not backport at all?

I mean I am okay with not backport to 24.11, but I find it hard to understand when to Backport and when not if it the comments are different.
On last Release I was asked to create backport s until EOL (for a different package), so is there any rule what to still Backport after the new release?
