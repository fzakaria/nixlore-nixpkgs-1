From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] microsoft-edge: re-init at 137.0.3296.68
Date: Sun, 01 Jun 2025 18:01:52 +0000
Message-ID: <411663.c2927626557@nixpkgs.nixlore.dev>
In-Reply-To: <411663@nixpkgs.nixlore.dev>
References: <411663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411663#issuecomment-2927626557
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added the labels for the back ports hoping that it will automatically back port, since we also need to make sure that the browser does not have CVEs in older versions. If not I will try to back port it manually for Both 24.11 and 25.05

Given vulnerabilities in browsers occurs on a weekly basis, browsers upgrades must always be backported. Even if it is not needed right now, it will be needed in a few week.

> Do we even need to back port to 24.11?

Yes, we still have about 1 month of security support left for 24.11.
