From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Mon, 22 Jan 2024 12:49:39 +0000
Message-ID: <281183.c1903940827@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1903940827
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you're missing a bump for the az-mgmt-compute dependency that's why the self-test of the cli are failing.

Thanks, I indeed missed that (and another bump). Should work now.

> Something must be wrong with how pytests are being run.

Yes, but I still don't have a clue what's wrong with them.
