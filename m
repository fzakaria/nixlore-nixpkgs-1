From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: qr-backup
Date: Sun, 23 Mar 2025 18:50:37 +0000
Message-ID: <343799.c2746363717@nixpkgs.nixlore.dev>
In-Reply-To: <343799@nixpkgs.nixlore.dev>
References: <343799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343799#issuecomment-2746363717
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I was referring to bisecting za3k/qr-backup#63.
~~za3k/qr-backup#60 is resolved on `master`.~~
Disregard; now encountering this on `master`

NixOS is technically source-based, so it commonly runs tests after install if a package is built locally.
‘Building’, in this case, just means patching a path and copying a script, but it would still be useful to have working tests to verify no new NixOS-specific issues occur when the package is updated.
