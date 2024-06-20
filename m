From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: 0.8.2 -> 0.9.0
Date: Thu, 20 Jun 2024 08:57:30 +0000
Message-ID: <320816.c2180170228@nixpkgs.nixlore.dev>
In-Reply-To: <320816@nixpkgs.nixlore.dev>
References: <320816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320816#issuecomment-2180170228
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320816` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.tpm2-pytss
- python311Packages.tpm2-pytss.dist
- python312Packages.tpm2-pytss
- python312Packages.tpm2-pytss.dist

  2 packages failed to build:

- swtpm
- swtpm.man
