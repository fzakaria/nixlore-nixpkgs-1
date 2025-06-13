From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: 0.24.1->0.25.0
Date: Fri, 13 Jun 2025 16:39:02 +0000
Message-ID: <416487.c2970922460@nixpkgs.nixlore.dev>
In-Reply-To: <416487@nixpkgs.nixlore.dev>
References: <416487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416487#issuecomment-2970922460
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This builds (locally) without changing the hash, so something is wrong..

Then you specify the new version but still fetch the sources for the old version from cache.nixos.org

You can specify an empty string as hash and will get the new hash in an error message during build.
