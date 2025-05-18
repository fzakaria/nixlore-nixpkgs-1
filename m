From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sun, 18 May 2025 16:36:37 +0000
Message-ID: <361155.c2889088716@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2889088716
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be relatively easy to do. But it is concerning that the release tarball contains additional files. Does the upstream repository contain a script that builds the release package?

Yes, the upstream uses github action for building their dist and .whl files: https://github.com/noaione/unrar2-cffi/blob/develop/.github/workflows/build.yml

I'm not sure why they include the test python files and not the .rar files, but my guess is that pypi does not like that in the source files uploaded to pypi.
