From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: 0.24.1->0.25.0
Date: Fri, 13 Jun 2025 16:52:25 +0000
Message-ID: <416487.c2970956623@nixpkgs.nixlore.dev>
In-Reply-To: <416487@nixpkgs.nixlore.dev>
References: <416487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416487#issuecomment-2970956623
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not an expert in this but my understanding is as follows: If something with this hash is present it will be used, no matter if the versions match. So you end up specifying a new version while still building the old one.
That's why something like `versionCheckHook` helps discover issues like this.
