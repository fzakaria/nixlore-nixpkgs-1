From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Let the CI check for proper file permissions (specifically the execute bit)
Date: Tue, 10 Jun 2025 12:31:01 +0000
Message-ID: <399344.c2959019577@nixpkgs.nixlore.dev>
In-Reply-To: <399344@nixpkgs.nixlore.dev>
References: <399344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399344#issuecomment-2959019577
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking of something like "If a plain text file starts with a she-bang, it should be executable. If it doesn't, it should not be.".

Could this be something that nixpkgs-vet checks, too? @philiptaron
