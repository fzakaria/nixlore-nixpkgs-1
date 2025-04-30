From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alan_2: unbreak on gcc 14, modernize; alan: modernize
Date: Wed, 30 Apr 2025 11:17:08 +0000
Message-ID: <400242.c2841655190@nixpkgs.nixlore.dev>
In-Reply-To: <400242@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242#issuecomment-2841655190
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI and nixpkgs-review are passing on build, diff LGTM (2 nits: `sha256` -> `hash`, and `runHook pre/postInstall`) that might be deal with in another pr
