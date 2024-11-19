From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] python3Packages: Fix and document the removal of the local `.overrideAttrs` attribute
Date: Tue, 19 Nov 2024 21:04:56 +0000
Message-ID: <357196.c2486750582@nixpkgs.nixlore.dev>
In-Reply-To: <357196@nixpkgs.nixlore.dev>
References: <357196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357196#issuecomment-2486750582
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.scikit-image.tests python312Packages.scikit-image.tests
@ofborg build python311Packages.pythonCatchConflictsHook.tests python312Packages.pythonCatchConflictsHook.tests
