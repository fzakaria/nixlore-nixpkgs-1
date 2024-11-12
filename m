From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.4.30 -> 0.5.1
Date: Tue, 12 Nov 2024 21:46:29 +0000
Message-ID: <354450.c2471649901@nixpkgs.nixlore.dev>
In-Reply-To: <354450@nixpkgs.nixlore.dev>
References: <354450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354450#issuecomment-2471649901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey small personal opinion, I don't think anything depends on uv yet in nixpkgs, so sending this to staging doesn't add anything and makes the update land later.
> That being said, I could be wrong and I do respect if you have a different opinion.
> Thank you both for the contribution!

I think that the rationale was to respect the release calendar for 24.11.
Any "breaking"/major update should be delayed to post-branch-off. This is why we decided to merge this update in staging.
