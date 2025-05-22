From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_23: 1.23.8 -> 1.23.9
Date: Thu, 22 May 2025 08:52:58 +0000
Message-ID: <404776.c2900424530@nixpkgs.nixlore.dev>
In-Reply-To: <404776@nixpkgs.nixlore.dev>
References: <404776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404776#issuecomment-2900424530
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this not receive a backport to 24.11? I would like to update a package there (teleport) which would fix a security issue, but this needs 1.23.9.

This would need to go to staging-24.11, not sure if there are still staging cycles for it, 24.11 will be EOL soon.
