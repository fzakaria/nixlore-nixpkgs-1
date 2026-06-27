From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `specialArgs`
Date: Sat, 27 Jun 2026 15:15:12 +0000
Message-ID: <410812.c4818695104@nixpkgs.nixlore.dev>
In-Reply-To: <410812@nixpkgs.nixlore.dev>
References: <410812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410812#issuecomment-4818695104
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like `moduleInputs` a lot, but they exist at the configuration level. They're not for any specific module.

If we had been more consistent about naming in the past, then `evalConfiguration { inputs }` would have been sufficient, but we have `evalModules`, so the parameter should probably be named `evalModules { configurationInputs }`.
