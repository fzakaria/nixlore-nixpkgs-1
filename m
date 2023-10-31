From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 31 Oct 2023 18:46:24 +0000
Message-ID: <264621.c1787800115@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1787800115
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's problematic to completely remove Media SDK because that means dropping support for CPUs older than 3 years.

My preference would be to have oneVPL dispatch to Media SDK and make the Media SDK derivation private to oneVPL. Intel mentions an unspecified security issue with Media SDK in their deprecation notice, so we could make an option that allows security conscious users to disable Media SDK dispatch.
