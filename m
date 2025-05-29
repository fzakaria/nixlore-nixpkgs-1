From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgal: 5.6.2 -> 6.0.1
Date: Thu, 29 May 2025 13:02:08 +0000
Message-ID: <381225.c2919325649@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225#issuecomment-2919325649
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, wasn't `openscad-unstable` working with CGAL 6 during your previous attempt? Something doesn't seem right.

The openscad-unstable build failure is due to manifold and is fixed as part of https://github.com/NixOS/nixpkgs/pull/409444
