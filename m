From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python312Packages.torch` on `x86_64-darwin`
Date: Thu, 02 Jan 2025 22:00:49 +0000
Message-ID: <370298.c2568434527@nixpkgs.nixlore.dev>
In-Reply-To: <370298@nixpkgs.nixlore.dev>
References: <370298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370298#issuecomment-2568434527
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

leaving `-Werror` on seems like a recipe for lots of breakages:

https://github.com/NixOS/nixpkgs/pull/367312
