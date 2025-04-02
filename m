From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] substituteAll: deprecate
Date: Wed, 02 Apr 2025 06:51:53 +0000
Message-ID: <395275.c2771502412@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275#issuecomment-2771502412
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question comes to mind: Should we immediately deprecate the bash function `substituteAll` as well? We have not replaced its usage throughout nixpkgs, yet, but even if we add bash/docs warnings now, eval would not fail, so we don't need to wait with deprecation until we're clean.

We can then clean this up in the next cycle - and remove the function itself immediately, too.
