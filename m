From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
Date: Mon, 20 May 2024 08:38:19 +0000
Message-ID: <312461.r2065687249@nixpkgs.nixlore.dev>
In-Reply-To: <312461@nixpkgs.nixlore.dev>
References: <312461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312461#pullrequestreview-2065687249
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

The commits are still off, though.

You should have exactly two commits:

```
maintainers: add roshaen
python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
```

The maintainer commit should come first, as the package needs to reference that entry.
