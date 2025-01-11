From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Sat, 11 Jan 2025 12:16:25 +0000
Message-ID: <360286.c2585238323@nixpkgs.nixlore.dev>
In-Reply-To: <360286@nixpkgs.nixlore.dev>
References: <360286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360286#issuecomment-2585238323
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Agree. Should we use `if: github.repository_owner == 'NixOS'` to skip all `get-merge-commit` `check` `request` jobs, or only the `request` job?
