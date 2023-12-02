From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 2.0.2
Date: Sat, 02 Dec 2023 15:07:12 +0000
Message-ID: <271676.c1837173333@nixpkgs.nixlore.dev>
In-Reply-To: <271676@nixpkgs.nixlore.dev>
References: <271676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271676#issuecomment-1837173333
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yarn complains
```console
Error output:
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
```
even though all the `yarn`s in the package.json were replaced with `yarn --offline`
