From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sabctools: 7.1.2 -> 8.0.0
Date: Mon, 16 Oct 2023 16:39:15 +0000
Message-ID: <261313.c1764867585@nixpkgs.nixlore.dev>
In-Reply-To: <261313@nixpkgs.nixlore.dev>
References: <261313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261313#issuecomment-1764867585
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I should have closed this instead. By merging this @NickCao, you have broken sabnzbd in master.

`2023-10-16 12:38:43,279::INFO::[notifier:123] Sending notification: Error - SABCTools disabled: no correct version found! (Found v8.0.0, expecting v7.1.2) (type=error, job_cat=None)`
