From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.thunar-vcs-plugin: init at 0.3.0
Date: Tue, 18 Feb 2025 15:48:05 +0000
Message-ID: <382545.c2666110722@nixpkgs.nixlore.dev>
In-Reply-To: <382545@nixpkgs.nixlore.dev>
References: <382545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382545#issuecomment-2666110722
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diffs here LGTM now :-)

> I will try to test this later.

I quickly tried this and I think I hit e.g. [thunar-vcs-plugin#11](https://gitlab.xfce.org/thunar-plugins/thunar-vcs-plugin/-/issues/11), seeing empty window in various places. It is unclear to me whether this is expected (since the issue is quite old). I won't block on this (since the project has release 1 month ago) ~~but just to make sure are you happy with your testing of the plugin~~ never mind after checking `git log --format=oneline | grep -v translation` I don't think the issue is worked on... :shrug:
