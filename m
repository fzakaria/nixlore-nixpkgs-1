From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: drop inactive maintainers, CODEOWNERS: init chromium
Date: Sat, 23 Dec 2023 11:19:24 +0000
Message-ID: <275459.c1868272512@nixpkgs.nixlore.dev>
In-Reply-To: <275459@nixpkgs.nixlore.dev>
References: <275459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275459#issuecomment-1868272512
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, sorry for not responding for quite a while!... :o I basically had the problem that I had way too much going on this year (at least mostly due to nice things) and my time management really "crashed". My Nixpkgs work really started suffering. I couldn't keep up with update feeds and notifications anymore and I also hid a bug where Chromium would cause 100% CPU usage (but only one core, IIRC) due to too many open GitHub tabs (basically my TODO list). This had been coming for a while as I had plenty of time as a student and picked up lots of packages (including Chromium and I even had to maintain LLVM a bit for Chromium) but unfortunately I didn't manage to drop packages in time so it all happened really abrupt when I didn't return to Nixpkgs/GitHub after a vacation (as it became too draining, especially with being 10+ days behind). Anyway, I wish I could've handled the transition better but unfortunately I also fear that we don't really have good Nixpkgs processes for such developments.

I'm now planning on catching up during the holidays and returning to Nixpkgs but with way less packages.

Removing me as Chromium maintainer is completely fine as I'm quite sure that I couldn't keep up anymore. I'm really glad that we finally have some new maintainers - thank you all! I could offer to help with reviews though if that would help (no promises but I should have enough time once I remove myself from the other packages I don't really use/maintain anymore).

> you all have been doing a tremendous job

+1 from me! :)

> It's just that it's been quite discouraging (at least for me) to see you all getting pinged all the time and not even a single sign of life.

Yeah, sorry about that...
That said, I was at least still reachable via Matrix (and hopefully also via Email) - it would've been nice if you'd reached out there as well (given that we already had a brief Matrix chat) but I get that there were probably more important things and I hope that means that I did at least not miss any major questions where I should've helped.

> Simply put, I did not expect reactions from you to this PR at all. Thanks! :)

Hehe, yeah, in my case it's due to the timing/holidays but it's often the case that "old" maintainers are basically passive maintainers where they still read the notifications but only step in if they feel that there's a need to. In the case of Chromium we also used `meta.maintainers` for testers to get notified about new PRs and for users of non-x86 architectures to also get notified about issues (e.g., in case they only apply to certain architectures). I documented this in [README.md](https://github.com/NixOS/nixpkgs/blob/ff1380cb3a936bc84d04059ca842af957f3ab513/pkgs/applications/networking/browsers/chromium/README.md#maintainers) but I see that it has become quite a bit outdated, unfortunately...

> But I also get that one might have better things to do now.

Yes, unfortunately... I still love NixOS/Nixpkgs but I had to prioritize/sacrifice due to "lack" of time (: (and Nixpkgs became quite a strain once I wasn't able to easily keep up anymore)

> In fact I've switched to Firefox because Chromium seems to be the new Flash player these days ;)

As an aside, IMO the web has become way out of hand (i.e., is broken) and all browsers suck with no real hope on the horizon. Chromium sucks because of Google and I lost hope in Firefox/Mozilla when they fired their future (Servo (and Rust) developers). Some links in case someone is interested:
- https://drewdevault.com/2020/03/18/Reckless-limitless-scope.html (impossible to implement the web correctly / securely / at all)
- https://drewdevault.com/2016/05/11/In-Memoriam-Mozilla.html (Mozilla becoming "bad" as well)
- https://drewdevault.com/2017/12/16/Firefox-is-on-a-slippery-slope.html (some past Mozilla incidents)
- https://drewdevault.com/2020/10/22/Firefox-the-embarassment-of-FOSS.html (quite some issues...)
  - https://calpaterson.com/mozilla.html (Firefox usage is down 85% despite Mozilla's top exec pay going up 400%)
- https://en.wikipedia.org/wiki/Mozilla_Corporation#Google (no current data but I feel like at this point Google is only interested to keep Firefox alive to avoid antitrust (anti-monopoly law) issues)

I wish there was hope on the horizon but I don't really see it... :(
So I guess all browsers suck and I'll keep using the ones that suck the least for my use-cases (not many web engines to choose from anyway).
At least ad blocking still works for now :) (to end on a happy note :D)
