From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Sat, 30 Mar 2024 22:14:32 +0000
Message-ID: <297212.c2028481419@nixpkgs.nixlore.dev>
In-Reply-To: <297212@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#issuecomment-2028481419
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still believe this should have been a `git mv` of the existing hook to `by-name` followed by one `inherit` line in `cuda-packages.nix`, but you're right it's better we move on
