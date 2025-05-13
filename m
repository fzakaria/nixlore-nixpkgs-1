From: "Tebro" <Tebro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.185.15
Date: Tue, 13 May 2025 11:00:15 +0000
Message-ID: <404938.c2876030884@nixpkgs.nixlore.dev>
In-Reply-To: <404938@nixpkgs.nixlore.dev>
References: <404938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404938#issuecomment-2876030884
X-GitHub-Login: Tebro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked this PR out and tried to build with `nix-build -A zed-editor` and I get an error `FileExistsError: [Errno 17] File exists: '/nix/store/sl33abmiggzv72scik2xb598wkbyq0v2-zed-editor-0.185.15-vendor/reqwest-0.12.15'`

Edit: never mind, I just now see that it is the same error posted above.
