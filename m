From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Fri, 09 May 2025 18:37:22 +0000
Message-ID: <403127.r2829377624@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#pullrequestreview-2829377624
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff lgtm, and it is the same as https://nixpkgs-update-logs.nix-community.org/python3Packages.tenacity/2025-05-03.log

Not sure why we fetch from PyPI though: this package also work for me with:
```nix
  src = fetchFromGitHub {
    owner = "jd";
    repo = "tenacity";
    tag = version;
    hash = "sha256-RmoW3gwblwoM4L9QTuc/7gLJJOSxMUYv7FmWxdf/KxE=";
 };
```

Also, maybe, while here, the `with lib;` in meta could be removed :)

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
