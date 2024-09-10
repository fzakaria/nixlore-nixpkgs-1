From: "RLado" <RLado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid storing secret API keys in nix store in oink module
Date: Tue, 10 Sep 2024 20:29:39 +0000
Message-ID: <340376.c2341954880@nixpkgs.nixlore.dev>
In-Reply-To: <340376@nixpkgs.nixlore.dev>
References: <340376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340376#issuecomment-2341954880
X-GitHub-Login: RLado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining. 

I have added the possibility to override the global API keys using `OINK_OVERRIDE_SECRETAPIKEY` and `OINK_OVERRIDE_APIKEY` environment variables. Hopefully this addresses your use case.

Let me know if you have any other comments or suggestions regarding this change.
