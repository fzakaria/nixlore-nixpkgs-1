From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Tue, 01 Apr 2025 11:20:45 +0000
Message-ID: <327978.c2769031683@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-2769031683
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like Meilisearch now supports a dumpless upgrade from 1.12 to newer versions: https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade

It's still experimental tho, and requires a CLI flag/env variable, but a step in the right direction.

See release notes for more details: https://www.meilisearch.com/blog/meilisearch-1-13
