From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sun, 27 Jul 2025 18:20:59 +0000
Message-ID: <387986.c3124583732@nixpkgs.nixlore.dev>
In-Reply-To: <387986@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#issuecomment-3124583732
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it not working yet?

I did some tests with reenabling tests but was not successful, because I was distracted by exams.

> I think it's not possible that you don't need to add `git-annex` as a dependency

I am not sure if I understand you correctly but I believe git-annex presence to be obligatory because of the core features of Datalad depending on it. The presence of Git is also obligatory but adding it to dependencies would be redundant since it is already a dependency of git-annex.
Datalad names only them on their homepage as dependencies.
https://github.com/user-attachments/assets/36c97b48-38e3-444f-9520-b47b3f9673fe
