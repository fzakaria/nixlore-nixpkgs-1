From: "kp-samuel-tam" <kp-samuel-tam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: 4.42.120 -> 4.44.59
Date: Thu, 29 May 2025 16:49:54 +0000
Message-ID: <404906.c2919990811@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906#issuecomment-2919990811
X-GitHub-Login: kp-samuel-tam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking at release notes at the moment, it seems that Linux doesn't have a stable release... so I will look at Darwin versions instead. So now `4.44.63` is only released as a beta here: https://slack.com/release-notes/mac-beta. And current stable is `4.44.60`: https://slack.com/release-notes/mac.

Looking at `4.44.60`, it was released as a beta on May 14, and later also as a stable on May 19. I guess if beta releases will become stable releases eventually, the package definition will be correct at some point. 😅

Then again, I think beta releases in nixpkgs should be marked as such and shouldn't be confused with stable. But if we really want that we can always make a `slack-beta`. :D
