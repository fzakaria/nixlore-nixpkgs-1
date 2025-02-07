From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 20:05:17 +0000
Message-ID: <373863.c2644021702@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2644021702
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @keenanweaver I have no issue with that but I'm a bit new to this process. Would it be better to let the bot's PR merge first, then apply my commit after that?

I don't think it matters too much how you go about it. Since the package's metadata is messed up (as that's what this PR is addressing), we can't do an automerge function on the bot's PR. So I think you should just make a second commit with the bot's changes to this one, and change the PR name to something like `bigpemu: 1.17 -> 1.18, fix metadata`. Please let me know if that doesn't make sense.

Edit: You'd probably just want to make the changes and do a rebase so it's all one commit instead.
