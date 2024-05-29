From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goss: 0.4.6 -> 0.4.7
Date: Wed, 29 May 2024 08:16:07 +0000
Message-ID: <312932.r2084648039@nixpkgs.nixlore.dev>
In-Reply-To: <312932@nixpkgs.nixlore.dev>
References: <312932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312932#pullrequestreview-2084648039
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ldflags should be changed to:

```nix
  "-X github.com/goss-org/goss/util.Version=v${version}"
```

I will open another PR
