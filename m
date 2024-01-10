From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: use system libgit2
Date: Wed, 10 Jan 2024 17:27:36 +0000
Message-ID: <280018.c1885292510@nixpkgs.nixlore.dev>
In-Reply-To: <280018@nixpkgs.nixlore.dev>
References: <280018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280018#issuecomment-1885292510
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the result of git remote -v?

```
orange	git@orange.local:lepiter (fetch)
orange	git@orange.local:lepiter (push)
origin	git@orange.local:lepiter (fetch)
origin	git@orange.local:lepiter (push)
```

> Can you confirm that you have ssh-agent running and loaded?

Yes. Also, I tested both versions of the package: with the fix and without the fix. The fixed package does not throw this error, while unfixed package throws.
