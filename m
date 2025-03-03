From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 23:05:42 +0000
Message-ID: <386013.r2655532192@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#pullrequestreview-2655532192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM except for some tiny bits and running tests. We always want to run them if feasible to not break things unintentionally. If we cannot run them we should always set doCheck = false.
