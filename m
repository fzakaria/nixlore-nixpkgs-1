From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.22.6 -> 1.22.10
Date: Mon, 29 Jul 2024 07:22:33 +0000
Message-ID: <330503.r2204121102@nixpkgs.nixlore.dev>
In-Reply-To: <330503@nixpkgs.nixlore.dev>
References: <330503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330503#pullrequestreview-2204121102
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks the build on Darwin, as the newer version requires CoreServices.

Proposed changes in https://github.com/NixOS/nixpkgs/pull/330806
