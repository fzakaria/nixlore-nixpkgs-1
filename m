From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `buildGoPackage`
Date: Sat, 08 Jun 2024 09:40:34 +0000
Message-ID: <318069.c2155897666@nixpkgs.nixlore.dev>
In-Reply-To: <318069@nixpkgs.nixlore.dev>
References: <318069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318069#issuecomment-2155897666
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Are you volunteering to add the mod files downstream?

Why do we need this? Go modules were designed to be compatible with existing ecosystem. Worst case, you can use local go.{mod,sum}, similar to Gemfile{,.lock} we already have in Ruby language framework.
Am I missing something here? Does this use case not work with buildGoModule (to be honest, I wouldn’t be surprised if it doesn’t given that it’s not the most idiomatic Nix/Nixpkgs piece of code I’ve seen)?
