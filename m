From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: add patch removing const statement
Date: Sat, 15 Feb 2025 05:10:22 +0000
Message-ID: <381493.r2619320284@nixpkgs.nixlore.dev>
In-Reply-To: <381493@nixpkgs.nixlore.dev>
References: <381493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381493#pullrequestreview-2619320284
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @cafkafk No, it's the compiling failing. Disabling checks for Darwin won't help.

Okay, then I suppose this makes sense. I'd prefer if this patch was still only enabled when `stdenv.isDarwin`, and if it had a few lines of comment explaining why this was nescesarry to do. 

In general, it feels a bit meh to be patching a crypto library, even if deprecated, so limiting the blast radius as much as possible here is nice.
