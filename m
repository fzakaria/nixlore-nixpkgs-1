From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 05 Mar 2025 13:11:44 +0000
Message-ID: <387274.r2661062482@nixpkgs.nixlore.dev>
In-Reply-To: <387274@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#pullrequestreview-2661062482
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Use `runTest`, not `handleTest`. See https://github.com/NixOS/nixpkgs/issues/386873
