From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Readeck: Service fails when trying to open config file
Date: Sat, 19 Apr 2025 11:21:10 +0000
Message-ID: <400044.c2816665372@nixpkgs.nixlore.dev>
In-Reply-To: <400044@nixpkgs.nixlore.dev>
References: <400044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400044#issuecomment-2816665372
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that if you set the secret key in `settings` then it will go unencrypted in your Nix store, the right usage here is to use `environmentFile`
