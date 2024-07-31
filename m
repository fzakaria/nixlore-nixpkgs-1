From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Wed, 31 Jul 2024 16:17:34 +0000
Message-ID: <328272.c2260893630@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2260893630
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait.

I added an `extraArgs` key and a `packages` key to the JSON. Seems to work OK.
