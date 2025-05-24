From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-gallery-app: 3.1.0 -> 3.1.1
Date: Sat, 24 May 2025 00:49:25 +0000
Message-ID: <407191.c2906156891@nixpkgs.nixlore.dev>
In-Reply-To: <407191@nixpkgs.nixlore.dev>
References: <407191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407191#issuecomment-2906156891
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build lomiri.lomiri-gallery-app lomiri.lomiri-gallery-app.passthru.tests nixosTests.lomiri-gallery-app nixosTests.lomiri-gallery-app.passthru.tests

(Test passes locally for me, not sure why both OfBorg Linuxes are struggling with it…)
