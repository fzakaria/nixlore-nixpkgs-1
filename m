From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 20:40:40 +0000
Message-ID: <351977.r2400183644@nixpkgs.nixlore.dev>
In-Reply-To: <351977@nixpkgs.nixlore.dev>
References: <351977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977#pullrequestreview-2400183644
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realise that some options are already enabled/disabled in other sub categories, but to "better group" these for sched-ext I moved some things around. Please feel free to edit my branch/point out if I made a mistake.

(Note: this is my first change to kernel config, so go easy on me if I messed up)
