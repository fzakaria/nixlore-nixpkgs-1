From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve error messages by removing `checkDependencyList` in `stdenv.mkDerivation`
Date: Tue, 05 Mar 2024 22:22:38 +0000
Message-ID: <293560.c1979737141@nixpkgs.nixlore.dev>
In-Reply-To: <293560@nixpkgs.nixlore.dev>
References: <293560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293560#issuecomment-1979737141
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for this PR !

The fix to pict-rs can be merged immediately, but the patching of stdenv needs to go through a lot more review and discussion.
Would you mind splitting this PR in two ?
Im happy to merge the pictrs part now and will try to reach out to more people for the stdenv fix.
