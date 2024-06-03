From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: 2.0.7 -> 2.0.8
Date: Mon, 03 Jun 2024 08:19:42 +0000
Message-ID: <316420.c2144575371@nixpkgs.nixlore.dev>
In-Reply-To: <316420@nixpkgs.nixlore.dev>
References: <316420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316420#issuecomment-2144575371
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks three of the most important consumers of this package. Updates to indilib require a simultaneous update to  indi-3rdparty/indi-full. I will make a follow up PR. Please don't merge this if it breaks half of its dependencies :)
