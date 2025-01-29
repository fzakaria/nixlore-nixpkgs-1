From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 16:01:36 +0000
Message-ID: <377616.c2622054371@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2622054371
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my sheep! 🐑  I can confirm that this actually solves the issue. 🥳  How did you find out that funny argument? 😓 But in that case, the issue is not Omnipath-specific at all, isn't it? How did it work on your clusters, before then? 😄 

> put prrte in propagatedUserEnvPkgs in openmi

Hm, that's what we did for all packages with mpi itself. I think it's the most reasonable solution.
