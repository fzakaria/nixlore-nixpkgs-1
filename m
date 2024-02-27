From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: fix versioning flags in build
Date: Tue, 27 Feb 2024 14:00:30 +0000
Message-ID: <291813.c1966615103@nixpkgs.nixlore.dev>
In-Reply-To: <291813@nixpkgs.nixlore.dev>
References: <291813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291813#issuecomment-1966615103
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Although that check will fail when cross compiling but id say this is an improvement

Agreed. I recommend everyone to use `boot.binfmt.emulatedSystems` with nixpkgs as it's far more stable. 
Unless we have automated tests that ensure that it works, cross compiling on nixpkgs will remain a brittle experience.

Also, `postInstall` will fail for the same reason.
