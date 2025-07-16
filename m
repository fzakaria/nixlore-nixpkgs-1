From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protozero: 1.8.0 -> 1.8.1
Date: Wed, 16 Jul 2025 12:20:33 +0000
Message-ID: <425544.c3078331712@nixpkgs.nixlore.dev>
In-Reply-To: <425544@nixpkgs.nixlore.dev>
References: <425544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425544#issuecomment-3078331712
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [upstream diff](https://github.com/mapbox/protozero/compare/v1.8.0...v1.8.1)
> 
> There seem to have been some changes ([mapbox/protozero@6cae9e9](https://github.com/mapbox/protozero/commit/6cae9e9ef179493bb50779db5e06dbdb6f713297)) about the dependencies (doxygen, graphviz, `DOXYGEN_DOT_FOUND`). Should we reflect them in any way?

We probably should analyze that more, but it wasn't apparent from [release notes](https://github.com/mapbox/protozero/releases/tag/v1.8.1) at all.
