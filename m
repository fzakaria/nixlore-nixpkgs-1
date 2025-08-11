From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.greenlet: Fix build on powerpc64*
Date: Mon, 11 Aug 2025 11:00:45 +0000
Message-ID: <422766.c3174237819@nixpkgs.nixlore.dev>
In-Reply-To: <422766@nixpkgs.nixlore.dev>
References: <422766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422766#issuecomment-3174237819
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, we've also added `-fomit-frame-pointer` in our downstream fork of Nixpkgs for LoongArch64 since the staging-next iteration before last (in https://github.com/loongson-community/nixpkgs/commit/aa1779ce64e6faabf45df70c3afb095ccdc5c813). Also, from the title of https://github.com/python-greenlet/greenlet/issues/395, I wonder if the flag is needed on more platforms...
