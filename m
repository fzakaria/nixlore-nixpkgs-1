From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] await: 1.0.2 -> 1.0.5
Date: Sat, 19 Oct 2024 13:08:05 +0000
Message-ID: <349294.c2423839383@nixpkgs.nixlore.dev>
In-Reply-To: <349294@nixpkgs.nixlore.dev>
References: <349294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349294#issuecomment-2423839383
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version bump LGTM, for the version tests, we should either use the finalAttrs pattern or versionCheckHook, to ensure the referenced one is actually the one we are building.
