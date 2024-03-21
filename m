From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black (python) is broken due to missing grammars
Date: Thu, 21 Mar 2024 15:53:40 +0000
Message-ID: <288380.c2012748357@nixpkgs.nixlore.dev>
In-Reply-To: <288380@nixpkgs.nixlore.dev>
References: <288380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288380#issuecomment-2012748357
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it was so random for me that I'm not sure either. I suspect that as I swapped between environments using nixpkgs 23.11 and unstable, I was switching black versions, and that's why deleting the cache solved it for me. To be honest, it was just a wild guess that prompted me to try that. I haven't had the issue come back since then.

I did remove the cache before running the black command in my shell (invoked as `black`, not via `python -m`).
