From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc: 1.59.1 -> 1.59.3
Date: Thu, 14 Dec 2023 01:12:12 +0000
Message-ID: <268425.c1854944450@nixpkgs.nixlore.dev>
In-Reply-To: <268425@nixpkgs.nixlore.dev>
References: <268425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268425#issuecomment-1854944450
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @marsam, this PR broke `python3Packages.jaxlib`: https://github.com/NixOS/nixpkgs/issues/273676#issuecomment-1854077869. Can you please either fix https://github.com/NixOS/nixpkgs/issues/273676 or revert this PR?
