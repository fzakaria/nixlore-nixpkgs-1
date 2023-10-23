From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] buildFHSEnv: disable security features by default
Date: Mon, 23 Oct 2023 14:05:10 +0000
Message-ID: <262726.c1775282432@nixpkgs.nixlore.dev>
In-Reply-To: <262726@nixpkgs.nixlore.dev>
References: <262726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262726#issuecomment-1775282432
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this will actually break anything, but it may be a problem to the (few) people that relied on these security features being on by default since 23.05. 

However, I think it would be better to hold on until 23.11. Any setup that broke as a result of #225748 has stood like that for months now, one more will not make much of a difference and we can put an explanation in the release notes.
