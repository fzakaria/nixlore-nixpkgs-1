From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 21 Oct 2025 20:32:37 +0000
Message-ID: <421125.c3429456179@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3429456179
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lets try another round, this time I would like to prevent fallout through a feature flag and still enable people to gather experience & maintain their non default data (e.g. jq example, where fetchurl is used instead of fetchFromGithub) - as outlined by @YorikSar above regarding the fetchers aspect only

https://github.com/NixOS/nixpkgs/pull/454333
