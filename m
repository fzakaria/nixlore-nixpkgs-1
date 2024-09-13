From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix expandOnBoot=false and rigid path to nix-path-registration
Date: Fri, 13 Sep 2024 10:33:24 +0000
Message-ID: <341071.c2348613880@nixpkgs.nixlore.dev>
In-Reply-To: <341071@nixpkgs.nixlore.dev>
References: <341071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341071#issuecomment-2348613880
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impermanence still has to persist certain paths, right?  So why not just make /nix-path-registration one of those paths?
