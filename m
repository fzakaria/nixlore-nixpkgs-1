From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 18:53:45 +0000
Message-ID: <330917.c2265961314@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265961314
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, I agree that most of these kernel's have common patches and features to provide. I like the idea of having a meta "custom" kernel that provides all features combined.

Though, I am against removing existing custom kernels that are being maintained properly, like Xanmod (maintained by @Shawn8901 and the rest) and zen kernel (maintained by @thiagokokada and @JerrySM64). These are updated quite frequently, there are so much a person can do in their free time!

IMHO, the custom kernel situation is nowhere near the kernel modules situation. Nobody maintains them properly and the bot Ryantm-r stays away (I think that's due to absence of a common updater script).

In cachyos kernel's defense, all I can say that it seems to be more optimised (benchmarks) and more maintainable, the patches repo is updated quite frequently with adopting newer features like sched-ext, though it is certainly not more popular than the existing ones like zen and xanmod.
