From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.150.0 -> 3.151.0
Date: Sat, 22 Feb 2025 08:57:28 +0000
Message-ID: <384023.c2676107496@nixpkgs.nixlore.dev>
In-Reply-To: <384023@nixpkgs.nixlore.dev>
References: <384023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384023#issuecomment-2676107496
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The most relevant change is https://github.com/pulumi/pulumi/pull/18618, which fixes schema caching when using immutable installation directory.

Note that `pulumi-yaml` (that benefits from this change) does not yet use pulumi version with this PR (see also https://github.com/pulumi/pulumi-yaml/pull/726#discussion_r1966465833). I’m not aware of other plugins that are affect by this change.
