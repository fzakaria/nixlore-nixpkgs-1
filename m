From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmg: 0.5.5 -> 0.5.7
Date: Sun, 28 Jan 2024 20:27:03 +0000
Message-ID: <284124.c1913712474@nixpkgs.nixlore.dev>
In-Reply-To: <284124@nixpkgs.nixlore.dev>
References: <284124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284124#issuecomment-1913712474
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a patch to fix your issue, and manually bumped this to 0.5.7 (so the patch applies properly). It launches fine for me now, but please give this another go - I don't have any ROMs to verify its functionality.

Edit: Note that the patch will interfere with the bot's ability to make automatic bumps, because the patch may fail to apply at some point. You'll have to manually keep track of when a new version is released, and submit your own bump + dropping of the patch.

Edit 2: Fixed URL & comment, patch was merged upstream.
