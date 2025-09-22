From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildPythonPackage: Enable direct attribute overriding via overrideAttrs (the non-staging ones)
Date: Mon, 22 Sep 2025 17:05:45 +0000
Message-ID: <376372.c3320228728@nixpkgs.nixlore.dev>
In-Reply-To: <376372@nixpkgs.nixlore.dev>
References: <376372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376372#issuecomment-3320228728
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging the Python people for inputs about the proposed `<pkg>.overrideAttrs` interface:
@hexa @mweinelt @natsukium

This PR will enable `<pkg>.overrideAttrs` overriding `src`, `removePythonDeps`, and `relaxPythonDeps`  directly; `build-system`, `dependencies`, and `pyproject` via `passthru`. Is it desirable?
