From: "MichaelBrunn3r" <MichaelBrunn3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plots: GLSL 3.30 is not supported
Date: Tue, 27 Aug 2024 09:31:06 +0000
Message-ID: <336981.c2312021941@nixpkgs.nixlore.dev>
In-Reply-To: <336981@nixpkgs.nixlore.dev>
References: <336981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336981#issuecomment-2312021941
X-GitHub-Login: MichaelBrunn3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought as a hotfix there might be a possibility to wrap the binary with an environment that has that environment variable set. I'm not an expert on derivations, don't know if that's possible.
Otherwise, this should be fixed in the next release of `plots` as the developers are already aware of it
