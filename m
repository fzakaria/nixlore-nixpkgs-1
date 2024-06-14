From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Fri, 14 Jun 2024 13:39:24 +0000
Message-ID: <319759.c2168077839@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2168077839
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattpolzin thanks for explaining the situation. I'll try patching out the system library lookups from canvas, essentially replacing this code with a `return false`:

https://github.com/Automattic/node-canvas/blob/f934f226fc01b2ccb4554d0056718a24279ac087/util/has_lib.js#L40-L50

I'm not sure how hard it is to do between the dependency downloads and install, but I'll give it a try soon.
