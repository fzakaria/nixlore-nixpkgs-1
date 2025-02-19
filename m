From: "zestsystem" <zestsystem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: fix most functionalities missing and dangling symlink
Date: Wed, 19 Feb 2025 05:18:32 +0000
Message-ID: <382261.c2667532779@nixpkgs.nixlore.dev>
In-Reply-To: <382261@nixpkgs.nixlore.dev>
References: <382261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382261#issuecomment-2667532779
X-GitHub-Login: zestsystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donovanglover Thanks for the feedback, and I applied the changes. In this case replacing yarnInstallHook fixed both issues simultaneously, so I have it as one commit addressing both issues.
