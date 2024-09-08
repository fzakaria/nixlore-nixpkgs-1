From: "RLado" <RLado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid storing secret API keys in nix store in oink module
Date: Sun, 08 Sep 2024 17:08:12 +0000
Message-ID: <340376.c2336756469@nixpkgs.nixlore.dev>
In-Reply-To: <340376@nixpkgs.nixlore.dev>
References: <340376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340376#issuecomment-2336756469
X-GitHub-Login: RLado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, author of Oink here. I can confirm that Oink only supports passing API keys through a configuration file; nevertheless, there is the possibility to override the configuration file using `oink -c <path to config.json>`.

I am not familiar with Nix but why can't you set the permission of the configuration file to disallow arbitrary reading? I am not against environment variables but I don't understand the safety benefits over the existing implementation.
