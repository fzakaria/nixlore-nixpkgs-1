From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The cause of reproducibility problem of bazel build in jaxlib
Date: Sun, 30 Jun 2024 12:06:52 +0000
Message-ID: <321920.c2198539989@nixpkgs.nixlore.dev>
In-Reply-To: <321920@nixpkgs.nixlore.dev>
References: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2198539989
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That file is fetched from an endpoint via: https://github.com/bazelbuild/rules_go/blob/master/go/private/sdk.bzl#L86-L87
I'm not sure why that file would change, but maybe the sdk versions released across the globe are not identical all at the same time. A solution could be to make it more reproducible by storing a fixed version of that file.

Do we know how exactly jaxlib depends on rules_go? It's must be a deep transitive dependency...
