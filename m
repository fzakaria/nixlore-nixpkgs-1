From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release 24.11] gradle 8.10.2 -> 8.12
Date: Thu, 13 Feb 2025 11:53:39 +0000
Message-ID: <381494.c2656367681@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494#issuecomment-2656367681
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8.12 release notes don't go into detail how the Kotlin release could break a build. I've reviewed the Kotlin 2.0.0 release notes and funny enough they don't even list what's breaking.

The other change about daemonJvm will definitely break a build using the old API. So I guess that's a show stopper.
