From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustPlatform.fetchCargoTarball: deprecate
Date: Fri, 31 Jan 2025 19:51:51 +0000
Message-ID: <378288.c2628258702@nixpkgs.nixlore.dev>
In-Reply-To: <378288@nixpkgs.nixlore.dev>
References: <378288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378288#issuecomment-2628258702
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `throw` still works in CI:

we could add an opt-in flag temporarily:
if set, do nothing; else, throw

And opt in at all currently known remaining usages of fetchCargoTarball
