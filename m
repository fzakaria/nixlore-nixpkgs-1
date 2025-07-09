From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.mkdocs-redoc-tag: 0.1.0 -> 0.2.0
Date: Wed, 09 Jul 2025 19:21:52 +0000
Message-ID: <421337.c3053748437@nixpkgs.nixlore.dev>
In-Reply-To: <421337@nixpkgs.nixlore.dev>
References: <421337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421337#issuecomment-3053748437
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg says:
> 
> ```
>        > * Building wheel...
>        > Successfully built mkdocs_redoc_tag-0.2.0-py3-none-any.whl
>        > Finished creating a wheel...
>        > Finished executing pypaBuildPhase
>        > Running phase: pythonRuntimeDepsCheckHook
>        > Executing pythonRuntimeDepsCheck
>        > Checking runtime dependencies for mkdocs_redoc_tag-0.2.0-py3-none-any.whl
>        >   - beautifulsoup4>=4.13.3 not satisfied by version 4.12.3
> ```

Yes, mkdocs_redoc_tag-0.2.0 depends on beautifulsoup4>=4.13.3, which was merged in https://github.com/NixOS/nixpkgs/pull/410371

What is the reason to backport this package? If we want to do that, I guess beautifulsoup4>=4.13.3 must be backported first.
