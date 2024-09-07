From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] labplot: 2.10.1 -> 2.11.1
Date: Sat, 07 Sep 2024 15:05:30 +0000
Message-ID: <334597.c2335383376@nixpkgs.nixlore.dev>
In-Reply-To: <334597@nixpkgs.nixlore.dev>
References: <334597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334597#issuecomment-2335383376
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find anything in their bugtracker.

To be clear, what I'm saying is that this sort of multi-window layout of the labplot workspace doesn't work for me in 2.11.0.  If I try to detach a full screen window, the window can't be resized and glitches out as soon as I move my mouse outside of it.

(screenshot from 2.**10**.1)
![image](https://github.com/user-attachments/assets/a3cca756-c3c3-45d6-9d97-2e20de1f72ff)

That said, I'm not going to open an issue on the LabPlot bugtracker because I don't really have the time to help them debug this (and since the problem is basically "the UI is almost completely broken in 2.11" and they seen unaware of this, this is going to be some weird interaction with NixOS or Wayland or my old Intel graphics card).

So, my plan here is to just wait.  If you also experience this problem, you're welcome to try to debug it.  If you don't see the problem, you're also welcome to grab my changes and open a different PR.
