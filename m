From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-risczero: 0.17.0 -> 1.1.1
Date: Wed, 02 Oct 2024 07:38:08 +0000
Message-ID: <345235.c2387818257@nixpkgs.nixlore.dev>
In-Reply-To: <345235@nixpkgs.nixlore.dev>
References: <345235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345235#issuecomment-2387818257
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why draft?

build is currently failing in sandboxed builds as the build.rs downloads artifacts from AWS.
