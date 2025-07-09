From: "Exeteres" <Exeteres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Wed, 09 Jul 2025 12:21:49 +0000
Message-ID: <264454.c3052458218@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-3052458218
X-GitHub-Login: Exeteres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WitteShadovv Thanks for the great work!

It works fine, but only when devmode is turned on, is that expected?

With devmode turned off the app cannot connect to the core service.

![image](https://github.com/user-attachments/assets/2c8244cf-19f1-4608-a17d-41839c39f9d6)

There is also an interesting thing called NixOS ... where the binary files have no stable path. My point is that we also have to add something like [rules](https://search.nixos.org/options?channel=unstable&show=services.opensnitch.rules&from=0&size=50&sort=relevance&type=packages&query=opensnitch) property to configure the rules for NixOS-managed binaries.
