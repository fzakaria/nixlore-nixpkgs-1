From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.48.9 -> 0.49.6
Date: Sun, 27 Apr 2025 03:44:22 +0000
Message-ID: <401864.c2832944462@nixpkgs.nixlore.dev>
In-Reply-To: <401864@nixpkgs.nixlore.dev>
References: <401864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401864#issuecomment-2832944462
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for me, but still get the dreaded `libEGL warning: egl: failed to create dri2 screen` in the terminal and require a `cursor --ozone-platform=x11` to get it running with a visible window.
