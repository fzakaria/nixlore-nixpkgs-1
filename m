From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Windmill 1.410.3 -> 1.474.0
Date: Sat, 15 Mar 2025 13:00:19 +0000
Message-ID: <387629.c2726536094@nixpkgs.nixlore.dev>
In-Reply-To: <387629@nixpkgs.nixlore.dev>
References: <387629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387629#issuecomment-2726536094
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thank you again for taking care of this.

I'm posting stuff I noticed since running windmill again, I get 2 errors

api/src/embeddings.rs:174: Failed to get config.json from hugging >
indmill-api/src/embeddings.rs:617: Failed to initialize model instance: c

The second failure being from a read only file system. There is probably some env var that we are forgetting to set or override.

the other error being ill-api/src/lib.rs:278: Error starting SMTP server: Implementation not open source
Most likely we should disable smtp by default or something along those lines

I'm not saying you should do it, I'm just posting this in case someone has a chance to have a look at some point.
