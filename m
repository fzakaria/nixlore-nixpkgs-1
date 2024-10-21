From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.1.5 -> 6.2
Date: Mon, 21 Oct 2024 18:06:13 +0000
Message-ID: <341487.c2427387546@nixpkgs.nixlore.dev>
In-Reply-To: <341487@nixpkgs.nixlore.dev>
References: <341487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341487#issuecomment-2427387546
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far I know what I observed: sddm shows up, I enter my password, press enter, the input field and buttons deactivate and nothing else happens. Repeats after reboot.
> 
> I'll give it another shot in some minutes when I get to my primary monitor that doesn't do weird stuff 🤞🏼 Since I'm not very used to kde debugging: Any particular logfiles/systemd units I should look out for?

I've been having this happen as well and have a hunch it's related to session restore. I have luck sometimes with switching to TTY 1 then back to TTY 7 to get the graphical session to actually show up for some reason.
