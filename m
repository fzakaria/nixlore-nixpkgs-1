From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 122.0.1 -> 123.0; 115.7.0esr -> 115.8.0esr
Date: Tue, 27 Feb 2024 06:23:55 +0000
Message-ID: <289987.c1965867382@nixpkgs.nixlore.dev>
In-Reply-To: <289987@nixpkgs.nixlore.dev>
References: <289987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289987#issuecomment-1965867382
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any known issues related to X11 mouse-cursor things in this Firefox release that I *somehow* managed to not find when searching the internet?

I ended up bisecting nixpkgs and this merge seems to be the one causing the issue of me not having the proper "hand" kind of X11 cursor when hovering over links and such in Firefox when running on NixOS 23.11 (*Edit*: since this commit there is no cursor-based indicator any more for me when I hover over links, i.e. I cannot tell if an element is clickable or not because half the buttons and links on this modern web are not marked as such, think of the GitHub logo at the top left of this page for instance, imagine the cursor just staying the same when hovering over it, that's the thing, just putting this in here to describe the issue as precisely as possible; the unaffected version I'm running right now is 122.0.1).
Well, technically the backport to 23.11 was the merge that came up, but this here seems like the proper place to ask if anyone knows anything about this before I did deeper.
It may be specific to my setup, I have barely checked anything yet, but I also haven't heard a big outcry from my bubble yet so I would assume this only hits a fairly small portion of users anyway, and finding something in a software as big as Firefox that causes this kind of behaviour.… uhh.… I'm not getting my hopes up just yet.

Since I've been bisecting (and for good measure rebooting my entire device for proper testing) for like the past half hour which means I won't debug this for a few hours, but if anyone else has a similar issue or knows of something related please ping me, otherwise I'll pick this up after I got some sleep and create a proper issue if this is something that I can't isolate to my setup specifically.
Any help is appreciated of course.
