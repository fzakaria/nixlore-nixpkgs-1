From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: should `system.autoUpgrade` still exist?
Date: Tue, 08 Oct 2024 21:08:55 +0000
Message-ID: <343996.c2400825026@nixpkgs.nixlore.dev>
In-Reply-To: <343996@nixpkgs.nixlore.dev>
References: <343996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343996#issuecomment-2400825026
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I was writing out a response, I started to backtrack on my above thoughts. I forget to consider that ultimately, this type of thing is **opt-in**, and anyone who chooses to do so, does so at their own discretion. Breakages can happen upgrading manually or automatically, so I guess my point is a bit moot.

Anyways I realize I'm arguing a nonsensical POV. I don't agree with automatic upgrades, but that's an entirely personal opinion, and it doesn't make sense on a broader scale. Furthermore, the _choice_ to opt into automatic upgrades is ultimately a personal one, and finally, there are realistically no issues an automatic upgrade would have that a manual upgrade wouldn't. If your system is going to break, it will break, and even then, we just get to roll back to a fixed state.

Closing 👋

What I was typing, for those curious
From my own experience and from what I see on the Discourse, GitHub issues, Matrix etc. upgrades have chances to cause regressions in people's working configuration. Just recently we had the whole NVIDIA and Linux 6.11 issue which broke a lot of people's configurations, we've had plenty of even larger-scale issues before that (looking at the Rust regressions), and then we've also had smaller regressions that only affect a smaller group yet deserve equal consideration. For the most part I also presume these users upgraded manually, only because there is usually no evidence of them suggesting otherwise (though admittedly that presumption itself is biased).

In a rolling distribution like NixOS, encouraging automatic upgrades seems to be akin to shooting oneself in the foot. To be fair, it's great that at least on NixOS a broken system can be rolled back from very easily thanks to generations, but I still believe that the practice shouldn't be encouraged. Everyone has unique configurations and its downright impossible to catch every single possible issue and regression that squeezes past our already comprehensive testing suite.
