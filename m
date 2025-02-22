From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/radarr,lidarr,readarr,whisparr,prowlarr: add settings option
Date: Sat, 22 Feb 2025 00:54:53 +0000
Message-ID: <384052.c2675893646@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052#issuecomment-2675893646
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'd care mainly if there was a way to set the various client API keys declaratively in Prowlarr, but that's not really doable from what I understand (except maybe if I hacked it in with some custom SQLite invocations...).


It is if we script the API! I have a WIP implemention of that in my private config, I can push it tomorrow if you're interested. Something like configarr or recyclarr might work here too.

All in all it's about a 40-line python script though, and most of it is just niceties. It's really not complex.

However I'd say we really shouldn't block this PR on that. I can make a PR later with that if I can get it working well enough.
