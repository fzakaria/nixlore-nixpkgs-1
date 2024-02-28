From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.azure-core: 1.28.0 -> 1.30.0, python311Packages.azure-keyvault-certificates: 4.7.0 -> 4.8.0
Date: Wed, 28 Feb 2024 13:36:30 +0000
Message-ID: <290902.c1969000802@nixpkgs.nixlore.dev>
In-Reply-To: <290902@nixpkgs.nixlore.dev>
References: <290902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290902#issuecomment-1969000802
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining failures are related to missing Python 3.12 support of `flask_sqlalchemy`, `nose` and `wandb`.
