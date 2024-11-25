From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetPackage` should set `strictDeps` by default
Date: Mon, 25 Nov 2024 14:05:34 +0000
Message-ID: <358824.c2498113464@nixpkgs.nixlore.dev>
In-Reply-To: <358824@nixpkgs.nixlore.dev>
References: <358824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358824#issuecomment-2498113464
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to get this in with my next batch of .net changes.  Here's what I'm thinking:

https://github.com/NixOS/nixpkgs/commit/6055356591bf5365b81f540fdae7b24955ae1e86

I verified that `strictDeps = false` works for `dafny`, but I'll try to properly fix it, and the other failures.
