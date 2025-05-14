From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 14 May 2025 20:08:25 +0000
Message-ID: <385960.c2881424243@nixpkgs.nixlore.dev>
In-Reply-To: <385960@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#issuecomment-2881424243
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 3,6k new lines of code in 15 functions, of which 3 are used, so far. The other 12 are not, yet.

I think such functions should be roughly introduced, when they are used in multiple places. And it would make review a lot easier, if they were introduced in pieces - together with changes actually using them.
