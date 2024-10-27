From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpdirfs: 1.2.5 -> 1.2.6
Date: Sun, 27 Oct 2024 16:33:47 +0000
Message-ID: <351506.c2440090088@nixpkgs.nixlore.dev>
In-Reply-To: <351506@nixpkgs.nixlore.dev>
References: <351506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351506#issuecomment-2440090088
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intentionally or accidentally? Linking a issue/pr/commit in the commit msg would be good

@Artturin Support for other operating systems has been intentionally removed upstream:

> I don't have the resources to test out compilation for Linux distributions
other than Debian. I also do not have the resources to test out compilation for
FreeBSD or macOS. Thereforce I have removed the instruction on how to compile
for these operating systems in the README for now. Please feel free to send me a
pull request to add them back in.

See https://github.com/fangfufu/httpdirfs/compare/1.2.5...1.2.6 and https://github.com/fangfufu/httpdirfs?tab=readme-ov-file#other-operating-systems

I'll add this to the commit message (EDIT: Done)
