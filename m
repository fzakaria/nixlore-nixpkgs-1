From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Tue, 01 Apr 2025 21:46:33 +0000
Message-ID: <327978.c2770759819@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-2770759819
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada we would need to upgrade meilisearch to 1.12.X at least before 25.05 then. It's currently at 1.11.3 on unstable
