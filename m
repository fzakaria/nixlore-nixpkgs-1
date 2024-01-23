From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't export `multiPaths` attribute
Date: Tue, 23 Jan 2024 01:27:11 +0000
Message-ID: <277494.c1905126851@nixpkgs.nixlore.dev>
In-Reply-To: <277494@nixpkgs.nixlore.dev>
References: <277494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277494#issuecomment-1905126851
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like it would work, but wouldn't it be simpler to remove the `multiPaths = null;` attribute from `notesnook`? It doesn't look like there are other packages that take advantage of this branch.
