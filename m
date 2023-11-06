From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.1.7 -> 23.3.0, bump patches
Date: Mon, 06 Nov 2023 06:52:34 +0000
Message-ID: <265740.c1794184867@nixpkgs.nixlore.dev>
In-Reply-To: <265740@nixpkgs.nixlore.dev>
References: <265740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265740#issuecomment-1794184867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what's happening upstream around 23.2.  There's been [no activity](https://gitlab.freedesktop.org/mesa/mesa/-/branches/active) in the branch for over five weeks now (only `staging/23.2`) and even 23.1 has newer changes and release than that.  No mention [in announcements](https://lists.freedesktop.org/archives/mesa-announce/), not even a proper announcement for _any_ non-RC 23.2 version.

For now it seems that we'll keep NixOS 23.11 on mesa-23.1, as I didn't notice anything very important in 23.2 and it didn't feel "stable enough" so far.
