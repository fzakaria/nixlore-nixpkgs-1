From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 04:53:04 +0000
Message-ID: <350069.c2505259678@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505259678
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that log complete? It feels like its missing error messages or something, I can't really get anything from it.
I wonder if something changed in Nixpkgs for enabling Cuda stuff? I don't see anything mentioned in the 24.11 release notes but maybe it's some under-the-hood change? Using the typical config.nixpkgs.cudaSupport to enable cuda stuff in packages definitely worked in the past but I wonder why both of you are having issues with it
