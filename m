From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Mon, 08 Dec 2025 23:15:43 +0000
Message-ID: <327978.c3629428902@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-3629428902
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done the upgrade to NixOS 25.11 (Meilisearch 1.14 -> 1.22.1) with the dumpless option and everything went fine. Perhaps we could enable this by default even though it is still experimental? Given how this service effectively breaks every time it is updated, I think it is worth the risk.
