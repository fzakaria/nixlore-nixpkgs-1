From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Mon, 10 Feb 2025 22:19:16 +0000
Message-ID: <376800.c2649372845@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2649372845
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working through that with me, @philiptaron.

My plan is to wait until this hits master, then lool once more whether somebody introduced any substituteAll and finally add a deprecation warning to it. We can then remove it after the 25.05 bump, I'd say.

That's, substituteAll, the nix function. No idea about the bash function, yet.
