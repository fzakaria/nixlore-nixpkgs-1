From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.containerapp: add new dependency
Date: Wed, 12 Feb 2025 08:06:36 +0000
Message-ID: <381361.c2652936947@nixpkgs.nixlore.dev>
In-Reply-To: <381361@nixpkgs.nixlore.dev>
References: <381361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381361#issuecomment-2652936947
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I only looked at the build result in https://github.com/NixOS/nixpkgs/pull/379321. I think we need to add an import check for the extension builder to prevent this in the future.
