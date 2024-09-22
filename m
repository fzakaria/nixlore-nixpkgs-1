From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: Add missing dependency for PostgreSQL DB
Date: Sun, 22 Sep 2024 12:00:31 +0000
Message-ID: <340369.r2320836640@nixpkgs.nixlore.dev>
In-Reply-To: <340369@nixpkgs.nixlore.dev>
References: <340369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340369#pullrequestreview-2320836640
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can find this file in the output: `/nix/store/j8k87j8a3qshv2w0g7ajii59pmj6l7p1-bazarr-1.4.3/share/bazarr/postgres-requirements.txt`

It contains this line:
```
psycopg2-binary>=2.9.5
```

How can I tell whether the dependency you added here is correct? Is there any easy test that I can run?
