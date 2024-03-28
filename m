From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Thu, 28 Mar 2024 20:11:31 +0000
Message-ID: <294347.c2026027074@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2026027074
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that would require temporarily removing documentation just to add it back in later, and i'm not convinced the field has much utility on its own.

yes, people could manually add it to their package, but the whole point of having the fallback logic avoiding a bunch of PRs adding it manually.
