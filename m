From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.accelerate: Bump version 1.0.0 -> 1.1.0 and fix few things
Date: Sat, 02 Nov 2024 23:35:09 +0000
Message-ID: <353184.c2453225148@nixpkgs.nixlore.dev>
In-Reply-To: <353184@nixpkgs.nixlore.dev>
References: <353184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353184#issuecomment-2453225148
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * After doing version bump, should we check if some tests started working again?

Ideally yes. You can try re-enabling them all and adding them back only if needed.



> Should we report about some of the failing tests to accelerate upstream?

Also yes, if the failures are not due to our testing setup (example, no need to report tests that are failing because of lacking internet access).
