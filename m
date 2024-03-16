From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pricehist: fix build
Date: Sat, 16 Mar 2024 06:14:53 +0000
Message-ID: <296064.c2001820555@nixpkgs.nixlore.dev>
In-Reply-To: <296064@nixpkgs.nixlore.dev>
References: <296064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296064#issuecomment-2001820555
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be under `nativeBuildInputs` rather than `nativeCheckInputs` - the latter is meant for `checkPhase`.
