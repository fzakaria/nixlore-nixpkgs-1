From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: make validation check a non blocking process
Date: Sat, 21 Oct 2023 09:09:11 +0000
Message-ID: <262388.c1773726766@nixpkgs.nixlore.dev>
In-Reply-To: <262388@nixpkgs.nixlore.dev>
References: <262388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262388#issuecomment-1773726766
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the same happens with Rust: if the lockfile is out of date, the build breaks. This is IMHO an upstream bug then and should be fixed upstream and patched away until then.

Also, what's the point of a validation if it's optional?
