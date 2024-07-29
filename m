From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textx: 3.0.0 -> 4.0.1
Date: Mon, 29 Jul 2024 21:25:28 +0000
Message-ID: <330047.c2257036755@nixpkgs.nixlore.dev>
In-Reply-To: <330047@nixpkgs.nixlore.dev>
References: <330047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330047#issuecomment-2257036755
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a build failure in `strictdoc`:
```
strictdoc> Checking runtime dependencies for strictdoc-0.0.58-py3-none-any.whl
strictdoc>   - textx==3.*,>=3.0.0 not satisfied by version 4.0.1
```
