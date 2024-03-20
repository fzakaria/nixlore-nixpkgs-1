From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 08:03:11 +0000
Message-ID: <297218.c2008985939@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2008985939
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Support for aliasing introduces complexity to cudaPackages for users and maintainers. Introducing a dependency on a new binary config flag doubles the total number configuration settings that we must support.

The flag is used elsewhere in Nixpkgs

>     It will make us lazy and reduce pressure to complete the migration to autoAddDriverRunpathHook.

About this. How do the top-level `aliases.nix` work that they show warnings and Ofborg doens't mind them? The point of aliases is to make it so that the deprecated attribute can be evaluated and it doesn't matter if it shows a warning, but if you get the warning when evaluating something _else_ - that's an error
