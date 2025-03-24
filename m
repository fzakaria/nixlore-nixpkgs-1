From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: set default location service to beaconDB
Date: Mon, 24 Mar 2025 20:44:08 +0000
Message-ID: <391845.c2749350195@nixpkgs.nixlore.dev>
In-Reply-To: <391845@nixpkgs.nixlore.dev>
References: <391845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391845#issuecomment-2749350195
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not on Codeberg and this is perhaps a bit out of scope or already mentioned somewhere I haven't found it but I was wondering if you could talk a little more about how your project will avoid falling to the same legal troubles that forced MLS to shut down.
> 
> There is some [discussion on Codeberg](https://codeberg.org/beacondb/beacondb/issues/59) in terms of legal structure for BeaconDB. Currently BeaconDB is not it's own/part of another legal entity, and is technically under my name as a [sole trader (AU)](https://business.gov.au/planning/business-structures-and-types/business-structures/sole-trader).
> 
> I am grateful to have met with a pro-bono lawyer ~5mo ago to discuss risks with this project, and they were confident that as BeaconDB is non-commercial there would be very little economic interest in going after this project. They also stated they would be prepared to back this project if it receives legal threats.
> 
> The main thing I've been working on is a technical solution to ensure data isn't locked in to BeaconDB, meaning that if BeaconDB was somehow impacted, the valuable amount of data and coverage that had been contributed would not go to waste and still be usable by third parties / a successor project, similar to how BeaconDB is able to use cell towers that Mozilla published.
> 
> The problem I've been trying to solve is how to publish this data safely, without significantly impacting the privacy of AP owners and contributors. After much discussion with the community on Matrix and Mastodon I've proposed a solution that I'm personally quite happy with: https://codeberg.org/beacondb/beacondb/pulls/100
> 
> > I believe you specifically reached out to the NixOS community as their foundation's legal jurisdiction is in The Netherlands, right?
> 
> @99linesofcode I didn't end up reaching out to the foundation as iirc it was undergoing some legal/governance changes. I haven't really looked into choosing a preferred legal jurisdiction for the project either, so any help on that would be appreciated :)

Let's take this (specifically) to Codeberg. I'll reply there
