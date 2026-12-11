From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] colmena: 0.4.0 -> 0.5.0
Date: Fri, 11 Dec 2026 21:45:54 +0000
Message-ID: <597706.c7635922964@nixpkgs.nixlore.dev>
In-Reply-To: <597706@nixpkgs.nixlore.dev>
References: <597706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597706#issuecomment-7635922964
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke in my config.

I don't see any obvious security-related fixes and no reason was stated in the PRs. Why was this backported?

I'm inclined to simply revert this if there is no such reason.

***

Reminder to please, as a general rule, never backport changes that include refactors with high risk for breakage when there is no specific pressing reason to do so.
