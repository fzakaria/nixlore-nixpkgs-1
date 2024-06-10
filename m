From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: atticd
Date: Mon, 10 Jun 2024 12:38:53 +0000
Message-ID: <317732.c2158236539@nixpkgs.nixlore.dev>
In-Reply-To: <317732@nixpkgs.nixlore.dev>
References: <317732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317732#issuecomment-2158236539
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked pr should fix the issue. the used override to set the `mainProgram` did nuke the meta attr, including the `plattforms`.
