From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 21:25:00 +0000
Message-ID: <305026.c2101506729@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2101506729
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vikunja maintainer here, not sure why the patch did not apply correctly. Vikunja uses Cypress in development which downloads platform-specific binaries so I'd imagine the hash is different for each platform.
That being said, Cypress is only used in tests so it should be safe to disable downloading these binaries for a more reproucible output: https://docs.cypress.io/guides/references/advanced-installation#Skipping-installation

FWITW, the official Vikunja builds in our CI are already using pnpm 9 and that seems to work fine.
