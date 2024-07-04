From: "Vcele" <Vcele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mongocxx:_3.8.2_=E2=86=92_3.10.2?=
Date: Thu, 04 Jul 2024 05:21:13 +0000
Message-ID: <324374.c2208140014@nixpkgs.nixlore.dev>
In-Reply-To: <324374@nixpkgs.nixlore.dev>
References: <324374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324374#issuecomment-2208140014
X-GitHub-Login: Vcele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Vcele 
> 
> Maybe you could use some kinds of things like 
>  buildInputs = [] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
>  
> I not a kind of darwin user ( i not even have one ), so just a guess.

Me neither, but I can try that. I just saw that the build failed for that system in the checks.
