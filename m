From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: 2024.10.21 -> 2024.11.16
Date: Mon, 09 Dec 2024 15:03:51 +0000
Message-ID: <363143.r2489078085@nixpkgs.nixlore.dev>
In-Reply-To: <363143@nixpkgs.nixlore.dev>
References: <363143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363143#pullrequestreview-2489078085
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me!

Tested with the following:
```
vcpkg new --application
vcpkg add port fmt
vcpkg install --x-install-root=vcpkg_installed
```

The package `fmt` was properly installed in the specified path

Reviewed-by: gracicot <gracicot@users.noreply.github.com>
