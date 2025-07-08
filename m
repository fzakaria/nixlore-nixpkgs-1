From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: 139.0.2 -> 140.0
Date: Tue, 08 Jul 2025 16:28:12 +0000
Message-ID: <423525.c3049587116@nixpkgs.nixlore.dev>
In-Reply-To: <423525@nixpkgs.nixlore.dev>
References: <423525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423525#issuecomment-3049587116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait... I guess we need a replacement for the patch, after all.
```
$ nix path-info -Sh ./result
/nix/store/yjnnbcgs9kpjx81y2507bka3wmy6n9dj-thunderbird-140.0      5.7 GiB
$ nix path-info -Sh ./result
/nix/store/6q3cm4mpwz6fl8136gr680ppiii8x75i-thunderbird-139.0.2    1.4 GiB
```
