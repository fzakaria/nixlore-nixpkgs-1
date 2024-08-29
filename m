From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.protobuf5: 5.27.2 -> 5.28.0
Date: Thu, 29 Aug 2024 15:21:17 +0000
Message-ID: <338157.c2318092340@nixpkgs.nixlore.dev>
In-Reply-To: <338157@nixpkgs.nixlore.dev>
References: <338157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338157#issuecomment-2318092340
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, it's not impossible, we "just" need to get bazel build for the source tarball to work. If we use the tarball I'm very much uncomfortable keeping `sourceProvenance = [ fromSource ]`
