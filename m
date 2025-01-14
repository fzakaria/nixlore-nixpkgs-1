From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: tag with knownVulnerabilities for CVE-2024-0406
Date: Tue, 14 Jan 2025 00:08:40 +0000
Message-ID: <373586.r2548266953@nixpkgs.nixlore.dev>
In-Reply-To: <373586@nixpkgs.nixlore.dev>
References: <373586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373586#pullrequestreview-2548266953
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, though I wouldn't be opposed to outright removing the package. Upstream says it was superseded with **[mholt/archives](https://github.com/mholt/archives)**, so I don't know if there's any point to keeping this around.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
