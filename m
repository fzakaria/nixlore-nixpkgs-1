From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo fixes
Date: Thu, 18 Jul 2024 12:06:56 +0000
Message-ID: <327729.c2236333237@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729#issuecomment-2236333237
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm done, but I don't have commit access to append to this PR. I'm providing the proposed commits either of 2 ways:

1. branch off of your PR branch in my fork: https://github.com/siriobalmelli/nixpkgs/tree/pr-327729

2. patchset:
  - [0001-modules-odoo-execute-autoInit-only-once.patch](https://github.com/user-attachments/files/16285706/0001-modules-odoo-execute-autoInit-only-once.patch)
  - [0002-modules-odoo-add-autoInitExtraFlags.patch](https://github.com/user-attachments/files/16285707/0002-modules-odoo-add-autoInitExtraFlags.patch)
  - [0003-tests-odoo-replace-db-init-workaround-with-services..patch](https://github.com/user-attachments/files/16285708/0003-tests-odoo-replace-db-init-workaround-with-services.patch)
