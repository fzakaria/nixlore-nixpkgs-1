From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/reviewers: actually ping maintainers when undrafting
Date: Wed, 11 Jun 2025 07:50:56 +0000
Message-ID: <415680.c2961606623@nixpkgs.nixlore.dev>
In-Reply-To: <415680@nixpkgs.nixlore.dev>
References: <415680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415680#issuecomment-2961606623
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backports failed with this:

```
To https://github.com/NixOS/nixpkgs
 ! [remote rejected]     backport-415680-to-release-24.11 -> backport-415680-to-release-24.11 (refusing to allow a GitHub App to create or update workflow `.github/workflows/periodic-merge-24h.yml` without `workflows` permission)
```

I remember seeing something similar a while back, but the error message didn't have that much detail. Maybe we need to elevate the privileges of the backport app to allow backporting changes to those files, too.

@infinisil can you look into giving the backport app the following privilege?

![2025-06-11T09:50:08,285994439+02:00](https://github.com/user-attachments/assets/d0c2b143-e607-4d35-b127-946c5fa6f47c)
