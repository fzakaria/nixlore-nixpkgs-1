From: "ZepsiZola" <ZepsiZola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ATLauncher 3.4.38.2 -> 3.4.40.1 (Update fixes bug)
Date: Sun, 13 Jul 2025 08:07:30 +0000
Message-ID: <424680.c3066708462@nixpkgs.nixlore.dev>
In-Reply-To: <424680@nixpkgs.nixlore.dev>
References: <424680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424680#issuecomment-3066708462
X-GitHub-Login: ZepsiZola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GetPsyched 
> What's the bug you're talking about? Is it related to #396123 or something else?

I just reinstalled the 3.4.38.2 version and tried to reproduce the bug I faced in the beginning. I still got the same bug. Here are the logs for that...
https://mclo.gs/fXNJHy0
From what I can tell it looks like a very similar bug if not the exact same one.

And yes, this PR updates to the latest upstream version which doesn't have this bug.

Edit: Upon reading https://github.com/NixOS/nixpkgs/issues/396123 completely, I can confirm that that is the same bug I faced.
