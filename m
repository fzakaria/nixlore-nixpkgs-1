From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchbase-shell: init at 1.0.0
Date: Mon, 14 Oct 2024 15:49:12 +0000
Message-ID: <347727.r2367050851@nixpkgs.nixlore.dev>
In-Reply-To: <347727@nixpkgs.nixlore.dev>
References: <347727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347727#pullrequestreview-2367050851
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Alright, LGTM. Good work.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] package builds on aarch64-linux
- [x] executables tested on x86_64-linux
- [x] executables tested on aarch64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden

Reviewed-by: maevii <maevii@users.noreply.github.com>
