From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixops_plugged: attrset of nixops builds, with varying plugin sets included
Date: Sat, 20 Jan 2024 14:05:26 +0000
Message-ID: <281883.c1902104184@nixpkgs.nixlore.dev>
In-Reply-To: <281883@nixpkgs.nixlore.dev>
References: <281883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281883#issuecomment-1902104184
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we make the composition more convenient? I think `withPlugins` is already pretty good. Maybe it just needs documentation.

If you mean dropping the package set entirely, and mandating the use of `withPlugins` -- wouldn't that constitute an extra raising of the complexity bar for the end user -- which, I think, would outright be deadly to a project in such a barely-alive state as Nixops..

Or do you mean that we just don't need the `full`-y plugged version?  My point for defining `full` was that the new scheme ought to express the current `nixops_unstable` for backward compatibility.  It also has a use case for the chivalrous people willing to periodically fix the whole thing : -)
