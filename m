From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catboost: 1.2.7 -> 1.2.8
Date: Wed, 16 Apr 2025 13:15:13 +0000
Message-ID: <399028.c2809557347@nixpkgs.nixlore.dev>
In-Reply-To: <399028@nixpkgs.nixlore.dev>
References: <399028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399028#issuecomment-2809557347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Target "library-cpp-neh" links to:

    openssl::openssl

  but the target was not found.
```

Maybe try to add `openssl` to `buildInputs`.
