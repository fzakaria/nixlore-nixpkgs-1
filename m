From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 23 Apr 2025 01:05:59 +0000
Message-ID: <400930.c2822813989@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2822813989
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fetched latest irrlicht was getting overridden by fixed irrlicht rev, meaning that irrlicht would never get an update

idk man, this is kinda risky. Remember what we talked about before? The reason that engine isn't versioned is because its an unstable rolling release. The only way to pin the version correctly is to have a bot like nixpkgs upkeep run the script every week to check for update.
