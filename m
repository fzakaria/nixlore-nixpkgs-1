From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wrangler_3.80.1_=E2=86=92_4.16.0?=
Date: Wed, 21 May 2025 00:30:15 +0000
Message-ID: <409155.c2896128746@nixpkgs.nixlore.dev>
In-Reply-To: <409155@nixpkgs.nixlore.dev>
References: <409155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409155#issuecomment-2896128746
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's weird overriding pnpm though, because in my flake, it only works on nixpkgs commit `e03df76c3a8ac2119f45ff18c9b994513dbb7a4c`

I'm unsure what that commit is, but I think there are two ways of moving forward.
* Push the specific version of pnpm that wrangler wants (9.12.0) - less likely since having every ver of pnpm in nixpkgs is expensive
* Patch wrangler's package.json to take (9.15.9) - what i have right now
* use something else instead of the pnpm_9 - more work
