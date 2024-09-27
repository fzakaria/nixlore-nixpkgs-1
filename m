From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Fri, 27 Sep 2024 15:35:54 +0000
Message-ID: <326094.c2379562420@nixpkgs.nixlore.dev>
In-Reply-To: <326094@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2379562420
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to take a stab at this.

It looks like it is a hell of a job to develop, as experimenting with the simplest Python derivation results in mass rebuilds. My idea to circumvent this while testing different approaches is to copy the related wrapping code, and wire up a new python derivation to stop cascading builds and also have some output that I can experiment with.

IDK if it is a viable approach.
