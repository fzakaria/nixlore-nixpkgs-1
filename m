From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 14 Feb 2025 14:48:14 +0000
Message-ID: <363533.c2659523393@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-2659523393
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can https://github.com/NixOS/nixpkgs/pull/381512 also be taken into account when testing? I know it may sound a bit too much (especially since it shouldn't do any breaking changes) but it patches a bug that I deem to be critical on kmscon (finally fixes it being hung when you log out. What's the point of using kmscon if VT's start being unusable?)
