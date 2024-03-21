From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji-15.0.0 openmoji-color 1.5hr build time
Date: Thu, 21 Mar 2024 20:23:29 +0000
Message-ID: <297644.c2013660014@nixpkgs.nixlore.dev>
In-Reply-To: <297644@nixpkgs.nixlore.dev>
References: <297644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297644#issuecomment-2013660014
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build has a (short) parallel build phase, but as the build tool (nanoemoji) is written in python the main part just takes a long time on a single CPU core. The `big-parallel` feature probably won't improve build times a lot either.

This is what I noticed. It was a single 1 threaded python script (almost) the entire time.

Hmm.... interesting stuff I guess....
