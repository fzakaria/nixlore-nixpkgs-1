From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Wed, 09 Jul 2025 09:33:49 +0000
Message-ID: <423001.c3051887876@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3051887876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out. I think the PR is good as-is, and none of the concerns raised should IMO be blocking. 

> There should be no difference between `nixpkgs-review --build-args "--max-jobs 1"` and `nix-build -A python3Packages.reflex`.

I've run into cases where it builds the package for a different python version, see https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3006003554.
