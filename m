From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document commonly used fetchgit flags
Date: Thu, 14 Nov 2024 10:35:03 +0000
Message-ID: <355685.rc1841988819@nixpkgs.nixlore.dev>
In-Reply-To: <355685.patch.1712d71ea76c@nixpkgs.nixlore.dev>
References: <355685@nixpkgs.nixlore.dev> <355685.patch.1712d71ea76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355685#discussion_r1841988819
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -755,25 +755,42 @@ Used with Subversion. Expects `url` to a Subversion directory, `rev`, and `hash`
> [...]
> +  Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
> +  Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.
> +- `deepClone`: Clone the entire repository as opposing to just creating a shallow clone.
> +  This implies `leaveDotGit`.
> +- `sparseCheckout`: Prevent git from fetching unnecessary blobs from server.
> +  This is useful if only parts of the repository are needed.
> +
> +  Example using `sparseCheckout` to only include some directories:

Please wrap this in `:::{.example}` so it gets highlighted properly
