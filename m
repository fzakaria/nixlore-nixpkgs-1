From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Birdtray hard codes a default path
Date: Thu, 29 Feb 2024 11:30:46 +0000
Message-ID: <291745.c1970938883@nixpkgs.nixlore.dev>
In-Reply-To: <291745@nixpkgs.nixlore.dev>
References: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745#issuecomment-1970938883
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As said above, that will only affect the _default_ path to thunderbird. That would break as soon as thunderbird updates and the config file points to a nonexistent binary.

If any patching were to be done, it would have to be done in `src/settings.cpp`, but that would break things for users who actually want to point to a binary elsewhere
