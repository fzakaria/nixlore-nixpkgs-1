From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 12:45:30 +0000
Message-ID: <393260.c2757912815@nixpkgs.nixlore.dev>
In-Reply-To: <393260@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#issuecomment-2757912815
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can add the `versionCheckHook` within this PR, in a new commit.
> 
> I add the `versionCheckHook` in the main package, not sure if it can be also added in the FHS env.

Have you tested it before pushing? Do you see the output in the build log that it has been working successfully ?
