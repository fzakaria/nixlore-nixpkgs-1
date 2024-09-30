From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Mon, 30 Sep 2024 08:03:07 +0000
Message-ID: <340162.c2382390371@nixpkgs.nixlore.dev>
In-Reply-To: <340162@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#issuecomment-2382390371
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really interesting. It makes sense for this script to become more and more independent. 

Things that bug me:
- The use of an env var and a wrapper to provide a default value. Right now it means the script cannot live outside of nixpkgs.
- Ultimately, the script may deserve a separate repo, like NixOS/auto-patchelf and independent management.
- MacOS state is uncertain.

Right now, I think it makes sense to merge into staging. I will take it on me to see if it breaks anything there.
