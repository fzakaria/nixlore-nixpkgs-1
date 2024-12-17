From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Tue, 17 Dec 2024 18:35:37 +0000
Message-ID: <363497.c2549295513@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2549295513
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that might be tricky to do in a way that doesn't break `configureNuget` in a nix shell (when PATH is set).  At least it seems more complicated than just adding the source.
