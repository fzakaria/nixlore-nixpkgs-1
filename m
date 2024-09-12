From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Thu, 12 Sep 2024 00:49:01 +0000
Message-ID: <337030.c2345040426@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2345040426
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the same issue I brought up in https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1640196706, where I also suggested `unsafeDiscardStringContext`, and the response was that it was impossible to fix.
