From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2md: init at 1.3.0
Date: Tue, 26 Mar 2024 18:23:42 +0000
Message-ID: <298707.r1961362615@nixpkgs.nixlore.dev>
In-Reply-To: <298707@nixpkgs.nixlore.dev>
References: <298707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298707#pullrequestreview-1961362615
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs fine on x86_64-linux and aarch64-darwin :heavy_check_mark: 

If you want to make csv2md available as `csv2md` python application, you can add this in the `pkgs/top-level/all-packages.nix` as well :)

```nix
csv2md = with python3.pkgs; toPythonApplication csv2md;
```

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
