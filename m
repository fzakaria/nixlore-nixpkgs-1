From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Fri, 14 Jun 2024 13:09:21 +0000
Message-ID: <319759.c2168010758@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2168010758
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d be interested in trying to fix canvas’s build from our end by finding a way to stop it from trying to use giflib, but I have not found time to look into patching or replacing somewhere between node dependency download and build.
