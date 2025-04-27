From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.48.9 -> 0.49.6
Date: Sun, 27 Apr 2025 17:15:43 +0000
Message-ID: <401864.c2833554887@nixpkgs.nixlore.dev>
In-Reply-To: <401864@nixpkgs.nixlore.dev>
References: <401864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401864#issuecomment-2833554887
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but still get the dreaded `libEGL warning: egl: failed to create dri2 screen`

This is a known issue with NixOS

> and require a `cursor --ozone-platform=x11` to get it running with a visible window

Oh. That's a new one. Could you file a bug for just that issue, please? (I need extra information to reproduce it. Until that's done, I'm glad you have a workaround.)
