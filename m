From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.findpython: add nixpkgs python to list of python_cmds
Date: Tue, 11 Mar 2025 07:34:33 +0000
Message-ID: <387365.c2712984928@nixpkgs.nixlore.dev>
In-Reply-To: <387365@nixpkgs.nixlore.dev>
References: <387365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387365#issuecomment-2712984928
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to patch findpython to fallback to nixpkgs python rather than propagateing python. Looking at https://github.com/trevorld/findpython/blob/1fe9742d212f5571bcae07958ca30c4d4c150352/R/find_python_cmd.r#L121, could probably add the python from nixpkgs there.
