From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpi: split dev into separate output, reduce closure size
Date: Fri, 02 Feb 2024 15:26:23 +0000
Message-ID: <285522.c1924098864@nixpkgs.nixlore.dev>
In-Reply-To: <285522@nixpkgs.nixlore.dev>
References: <285522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285522#issuecomment-1924098864
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nixpkgs-review is still running but there are at least some, although surprisingly few, failures. The most notable from my perspective:

  * hoomd-blue
  * gromacs
  * dbcsr

Otherwise, I'm very happy with a reduced size MPI :+1:
