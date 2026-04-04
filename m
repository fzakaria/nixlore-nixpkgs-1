From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make ec2 tests a channel blocker
Date: Sat, 04 Apr 2026 07:51:15 +0000
Message-ID: <365623.c4186706935@nixpkgs.nixlore.dev>
In-Reply-To: <365623@nixpkgs.nixlore.dev>
References: <365623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365623#issuecomment-4186706935
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And please, don't add new channel blockers for tests which don't have `.meta.maintainers`

Whatever are we supposed to do whenever such tests fail?
