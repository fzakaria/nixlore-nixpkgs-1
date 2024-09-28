From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.albucore: 0.0.15 -> 0.0.17
Date: Sat, 28 Sep 2024 14:14:20 +0000
Message-ID: <344765.c2380654457@nixpkgs.nixlore.dev>
In-Reply-To: <344765@nixpkgs.nixlore.dev>
References: <344765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344765#issuecomment-2380654457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Why did you remove `disabled`?

I tend to remove those lately when it is way older than 3.11.
It removes maintenance burdens and doesn't cause any harm IMO.
