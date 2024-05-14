From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-allauth: compile `.mo` files
Date: Tue, 14 May 2024 14:01:31 +0000
Message-ID: <306553.c2110326401@nixpkgs.nixlore.dev>
In-Reply-To: <306553@nixpkgs.nixlore.dev>
References: <306553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306553#issuecomment-2110326401
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`preBuild` strikes me as a better choice. If you do want to stick with `configurePhase` then please add `runHook preConfigure` and `runHook postConfigure`
