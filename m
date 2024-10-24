From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Thu, 24 Oct 2024 16:40:40 +0000
Message-ID: <296769.c2435763707@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2435763707
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really hope that this can support an interface like https://github.com/NixOS/nixpkgs/issues/227327. IMO that’s the only way we’ll ever get a truly usable cross‐compilation interface and finally kill off splicing. I think that moving away from the dependencies‐as‐function‐arguments style will both reduce duplication and make overrides more usable.
