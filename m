From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gcovr: init at 8.4; gcovr: use python3Packages.gcovr
Date: Sat, 12 Dec 2026 14:17:54 +0000
Message-ID: <601345.c7653131455@nixpkgs.nixlore.dev>
In-Reply-To: <601345@nixpkgs.nixlore.dev>
References: <601345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601345#issuecomment-7653131455
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient as the gcovr maintainer, could you review this? It only moves the derivation to `python-modules`, without other changes, and keeps 8.4, so it does not conflict with your bump in #485804.

@doronbehar this is one of the follow-up PRs that I mentioned in #592731.
