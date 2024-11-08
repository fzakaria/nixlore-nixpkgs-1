From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: 4.5.4 -> 5.1.0
Date: Fri, 08 Nov 2024 17:49:18 +0000
Message-ID: <353561.c2465424890@nixpkgs.nixlore.dev>
In-Reply-To: <353561@nixpkgs.nixlore.dev>
References: <353561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353561#issuecomment-2465424890
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, dotnet is a bit confusing. Because I am using `nix-build -A galaxy-buds-client` locally and the package builds just fine..

This is the error thrown by the ofborg aarch64-linux check. I haven't looked if it was already broken on aarch64-linux, yet. 

Actually, looks like it is https://hydra.nixos.org/build/277171811
