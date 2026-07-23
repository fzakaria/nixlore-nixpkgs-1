From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis: add sequential upgrade path through 8.1
Date: Thu, 23 Jul 2026 08:25:34 +0000
Message-ID: <409138.c5056110229@nixpkgs.nixlore.dev>
In-Reply-To: <409138@nixpkgs.nixlore.dev>
References: <409138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409138#issuecomment-5056110229
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has been languishing too long, it's over a year old.

I rebuilt this PR on current master and expanded it to cover the complete upstream production upgrade sequence:

 `5.0 → 7.0 → 7.1 → 7.2 → 7.3 → 8.0 → 8.1`

Existing systems will stay on `ocis_5-bin`, while new NixOS 26.11 systems default to `ocis_81-bin`.
