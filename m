From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Wed, 18 Dec 2024 10:47:53 +0000
Message-ID: <359126.c2550990776@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2550990776
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem like that could be the case. I haven't read entire bindiff source code, but I've found at least 1 place where that is the case. https://github.com/google/bindiff/blob/main/java/ui/src/main/java/com/google/security/zynamics/bindiff/processes/DiffProcess.java#L109

I'm in favor of built from source + copied `UI.jar`. I'll close this PR and continue discussion on the other PR.
