From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd-oomd: add After=systemd-sysusers.service
Date: Fri, 11 Jul 2025 13:08:54 +0000
Message-ID: <424035.c3062282338@nixpkgs.nixlore.dev>
In-Reply-To: <424035@nixpkgs.nixlore.dev>
References: <424035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424035#issuecomment-3062282338
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently use 257.6, it's not yet part of our upstream unit because it only was added in 
[36dd4296806b5541eb67cd13c535eb0fe3213121](https://github.com/systemd/systemd/commit/36dd4296806b5541eb67cd13c535eb0fe3213121).

I'm ok with adding this, but it should be dropped again once we're on 258, so please add a comment to the line so we know when we can remove it again.
