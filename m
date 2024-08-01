From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: 3.59.0 -> 3.76.1
Date: Thu, 01 Aug 2024 11:19:03 +0000
Message-ID: <331340.c2262790886@nixpkgs.nixlore.dev>
In-Reply-To: <331340@nixpkgs.nixlore.dev>
References: <331340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331340#issuecomment-2262790886
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might cause regressions due to https://github.com/buildkite/agent/issues/2916, if we don't also add `PrivateTmp=yes`, which might however also break valid usecases. Let's see if we hear back from upstream before applying that workaround.
