From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: 0.24.1->0.25.0
Date: Fri, 13 Jun 2025 16:43:00 +0000
Message-ID: <416487.c2970932470@nixpkgs.nixlore.dev>
In-Reply-To: <416487@nixpkgs.nixlore.dev>
References: <416487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416487#issuecomment-2970932470
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I didn't know that. Building with `lib.fakeHash` fails as it should. Why would it be a cache hit when the version is wrong?
