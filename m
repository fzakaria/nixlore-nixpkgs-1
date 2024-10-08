From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.0707 -> 9.1.0765
Date: Tue, 08 Oct 2024 07:39:18 +0000
Message-ID: <347158.c2399082847@nixpkgs.nixlore.dev>
In-Reply-To: <347158@nixpkgs.nixlore.dev>
References: <347158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347158#issuecomment-2399082847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I believe so.  It should get into `master` in just a few days, and we still save infra time by not doubling the rebuilds (`master` + `staging-next`) + maybe some plugins for darwin haven't even built for `staging-next` yet.
