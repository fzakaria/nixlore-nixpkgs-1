From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: 3.59.0 -> 3.76.1
Date: Fri, 02 Aug 2024 12:29:56 +0000
Message-ID: <331340.c2265250887@nixpkgs.nixlore.dev>
In-Reply-To: <331340@nixpkgs.nixlore.dev>
References: <331340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331340#issuecomment-2265250887
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the `PrivateTmp` workaround, and documented the change in the release notes, alongside with instructions on how to return to the old behaviour.
