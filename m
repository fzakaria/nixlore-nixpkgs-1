From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: 2024.3 -> 2024.4
Date: Tue, 20 Aug 2024 16:03:18 +0000
Message-ID: <334917.c2299212389@nixpkgs.nixlore.dev>
In-Reply-To: <334917@nixpkgs.nixlore.dev>
References: <334917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334917#issuecomment-2299212389
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this fix the fact that the `relay` command is broken? It seems weird, it's a grpc error, as if the daemon got updated independently of the cli.
