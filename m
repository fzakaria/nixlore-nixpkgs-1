From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Mon, 29 Jul 2024 08:36:33 +0000
Message-ID: <320106.c2255335147@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106#issuecomment-2255335147
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will cause an absolute tonne of rebuilds.

In that case, you should probably redirect this PR to the `staging` branch.
Edit: Although, with the `optional isDarwin` check it looks like it might not be that many (?)
