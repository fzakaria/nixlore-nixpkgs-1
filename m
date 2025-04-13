From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envision: Cannot build any profile outside of WiVRn
Date: Sun, 13 Apr 2025 02:32:55 +0000
Message-ID: <378252.c2799557050@nixpkgs.nixlore.dev>
In-Reply-To: <378252@nixpkgs.nixlore.dev>
References: <378252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378252#issuecomment-2799557050
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that after about 30 minutes of compiling, WMR does hit the libtiff issue. I'll see if I can open a PR to fix that.

EDIT: This seems like it might be a bug in basalt-monado. I'll submit the PR there if the patch fixes the issue.
