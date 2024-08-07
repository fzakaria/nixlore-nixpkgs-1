From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-restful: drop nose dependency
Date: Wed, 07 Aug 2024 18:40:26 +0000
Message-ID: <330876.c2274108170@nixpkgs.nixlore.dev>
In-Reply-To: <330876@nixpkgs.nixlore.dev>
References: <330876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330876#issuecomment-2274108170
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that  `changedetection-io` (which depends on this package) can now be built, while without this PR it can not be :+1:
