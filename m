From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cosmic-*: update maintainers to COSMIC team
Date: Thu, 10 Apr 2025 20:06:25 +0000
Message-ID: <397791.c2795042994@nixpkgs.nixlore.dev>
In-Reply-To: <397791@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791#issuecomment-2795042994
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer if those `updateScript` and `libcosmicAppHook` changes were added in their own separate PRs.

I think adding `updateScript` in this PR is also fine since it won't cause any rebuilds. I will move the other `cosmic-notification` changes since it does. But the rest should be fine.

> I recommend you hold off on this a bit. I'm close to finishing #397209 and that will require you to rebase a bit. That will be painful and I don't want you to rebase constantly. :)

It shouldn't really cause any merge conflicts, so it is fine. But I can rebase it if it does
