From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 07 Oct 2026 12:22:19 +0000
Message-ID: <399775.c6037803145@nixpkgs.nixlore.dev>
In-Reply-To: <399775@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#issuecomment-6037803145
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi
I incorporated your changes after thinking it through again. Having the fetching be separate in the FOD is better in the long term. And if the non-FOD part breaks somehow because of having separate source replacements, we can still use the separated FOD to make a non-separated final layout.
