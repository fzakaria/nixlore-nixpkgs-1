From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Fri, 14 Jun 2024 13:51:43 +0000
Message-ID: <319759.c2168100396@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2168100396
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another place to potentially patch would be https://github.com/Automattic/node-canvas/blob/f934f226fc01b2ccb4554d0056718a24279ac087/binding.gyp#L24 (change to 'false'). The switch at the bottom of the `has_lib` file uses the same function for Cairo and giflib, the former of which we do want it to build against, so that's a consideration as well.
