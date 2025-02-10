From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.57.0 -> 1.58.0
Date: Mon, 10 Feb 2025 14:42:37 +0000
Message-ID: <379812.c2648208218@nixpkgs.nixlore.dev>
In-Reply-To: <379812@nixpkgs.nixlore.dev>
References: <379812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379812#issuecomment-2648208218
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I couldn't find any way to have a specific check disabled (beyond creating a patch specifically for those tests, which would be tricky considering I don't have a mac to test with), so I disabled them just for darwin, hope this is OK. I left a comment explaining why they're disabled.
