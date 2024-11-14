From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lima`: 0.22.1 -> 1.0.1 (also fixes `vz`)
Date: Thu, 14 Nov 2024 23:40:09 +0000
Message-ID: <355729.c2477629758@nixpkgs.nixlore.dev>
In-Reply-To: <355729@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729#issuecomment-2477629758
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, apparently so. However going by the log above it does not actually build in practice, so either that should be fixed or `meta.badPlatforms` should probably be set.
