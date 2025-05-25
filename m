From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 25 May 2025 16:21:21 +0000
Message-ID: <410741.c2907924317@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-2907924317
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ranomier that's exactly what is the case here, a user could say "I cannot run blender from nixos" and then copilot would go "i see there are 20 dependencies that could be the problem here, let's file 20 issues". This is of course hyperbole but still a lot of unwanted slop get filed. "Deal with them one by one" does not seem very productive to me.

Also I think that instead of calling this shadowboxing, I think this should be called "being cautious and having a healthy discussion". Daniel Stenberg, head of curl, encounters this problem a lot already and he has explicitly stated that they no longer want any AI contributions. Some links from their [mastodon account](https://mastodon.social/@bagder@mastodon.social):
- [CycloneDX drops bug bounty program](https://github.com/CycloneDX/cyclonedx-rust-cargo/pull/786), [toot](https://mastodon.social/@bagder/114556922692228300)
- [Most recent curl Hackerone AI bounty](https://hackerone.com/reports/3158093), [toot](https://mastodon.social/@bagder/114550250495951201)
- [Curl AI policy](https://curl.se/dev/contribute.html#on-ai-use-in-curl)

This is a very real and very time costing problem.

A very quick and easy thing to do is at least prohibit or strongly discourage filing these kinds of issues with Copilot in `CONTRIBUTING` as done in curl. Other projects are adopting these standards from curl too. Or in the issue template a new checkbox under "this issue is relevant to nixpkgs", "I have not used AI to submit this issue". Then we could hold reporters accountable.
