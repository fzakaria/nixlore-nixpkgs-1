From: "Saeverix" <Saeverix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Wed, 15 Jan 2025 13:07:28 +0000
Message-ID: <374021.c2592813559@nixpkgs.nixlore.dev>
In-Reply-To: <374021@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#issuecomment-2592813559
X-GitHub-Login: Saeverix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's still `biometric.unix.main.ts` in https://github.com/bitwarden/clients/tree/desktop-v2025.1.0/apps/desktop/src/key-management/biometrics, so we are good on that.

I think it's best to let #347350 and #371479 be fixed in their own separate pull requests, since it's not really related to the update that I am doing. @nyawox it might be useful if you post your mentioned solutions in both issues.
