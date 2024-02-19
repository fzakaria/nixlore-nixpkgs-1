From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] killerbee: init at 3.0.0-beta.2
Date: Mon, 19 Feb 2024 22:55:29 +0000
Message-ID: <282429.c1953250253@nixpkgs.nixlore.dev>
In-Reply-To: <282429@nixpkgs.nixlore.dev>
References: <282429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282429#issuecomment-1953250253
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe you should use the finalAttrs pattern here instead of the rec.

Last time I check `finalAttrs` didn't play nice with `python3.pkgs.buildPythonApplication`. I will keep an eye on this and update later.
