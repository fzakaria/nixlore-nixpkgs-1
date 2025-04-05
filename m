From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: 9.1 -> 9.2
Date: Sat, 05 Apr 2025 14:45:10 +0000
Message-ID: <396227.c2780786732@nixpkgs.nixlore.dev>
In-Reply-To: <396227@nixpkgs.nixlore.dev>
References: <396227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396227#issuecomment-2780786732
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. I just tried applying the commits to 8.12. It fails with 
```
> applying patch /nix/store/s94imr1ijz2kwjl873qqvk6bbc3qlmhm-fix-CVE-2025-2946.patch
┃        > patching file web/pgadmin/static/js/utils.js
┃        > Hunk #1 FAILED at 602.
┃        > 1 out of 1 hunk FAILED -- saving rejects to file web/pgadmin/static/js/utils.js.rej
```
maybe we should update to 9.2 for 24.11?
