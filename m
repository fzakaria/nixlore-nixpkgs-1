From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timeshift: 24.06.3 -> 24.06.5
Date: Fri, 06 Dec 2024 15:39:55 +0000
Message-ID: <362439.c2523520297@nixpkgs.nixlore.dev>
In-Reply-To: <362439@nixpkgs.nixlore.dev>
References: <362439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362439#issuecomment-2523520297
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 Does the "Browse" button work?

The button is not working on my system (complaining `xdg-open: no method available for opening '/run/timeshift/406074/backup'`), which is not a regression of this update. If it still doesn't work when there are existing snapshots, we could fix it in another PR.
