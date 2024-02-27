From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mattermost_8.1.10_=E2=86=92_9.5.1?=
Date: Tue, 27 Feb 2024 15:26:08 +0000
Message-ID: <291409.c1966812299@nixpkgs.nixlore.dev>
In-Reply-To: <291409@nixpkgs.nixlore.dev>
References: <291409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291409#issuecomment-1966812299
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should i just do that here in this PR as well? (feels like a slightly different thing, so if it's preferred I'd be happy to open a second PR after this one's been merged)

I would recommend keeping this PR to the bump itself and then creating another PR for other changes, such as making `mmcli` depend on the `mattermost` derivation.

Will hit the merge button now, but let this not prevent you from discussing details about the `mmcli`-thingy with one another :)
