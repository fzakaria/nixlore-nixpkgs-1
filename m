From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atlassian-{bamboo,confluence,crowd,jira}: rm techknowlogick from maintainers for atlassian packages, nixfmt, move to pkgs/by-name
Date: Sat, 02 Nov 2024 03:43:11 +0000
Message-ID: <353049.r2411141702@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049#pullrequestreview-2411141702
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good. I’m a bit concerned about the maintenance state, though, given how long these packages have gone without security updates in the past; I am wondering if we should consider dropping them rather than carrying packages into 24.11 that are likely to become vulnerable during its lifespan.

@WilliButz @ciil @megheaiulian Are you still interested in maintaining Atlassian packages?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
