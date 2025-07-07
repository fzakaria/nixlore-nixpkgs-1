From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: fix build after assimp update
Date: Mon, 07 Jul 2025 17:32:30 +0000
Message-ID: <423267.c3046016881@nixpkgs.nixlore.dev>
In-Reply-To: <423267@nixpkgs.nixlore.dev>
References: <423267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423267#issuecomment-3046016881
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, rebuild count tags missing? Indeed the patch looks fine, especially if upstream already merged it. I didn't initially catch this because many of the assimp dependents go through qt (including the slow qtwebengine build), i didn't catch f3d was a direct dependent that is also somewhat important. I should have checked...

Might it make sense to add `f3d` to assimp `passthru.tests` to make sure this doesn't happen again?
