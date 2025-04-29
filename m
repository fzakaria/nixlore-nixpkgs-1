From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Tue, 29 Apr 2025 00:50:35 +0000
Message-ID: <402220.c2837140848@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2837140848
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver I don't see myself creating an FHS wrapper for this. Looks too complex for me seeing how Lutris does it.

Not sure why it's not grabbing the latest UMU-Proton version. `umu-run` can get the latest version without the launcher, so maybe it is something to do with how the launcher generates the `umu-run` command? I do see a space here `PROTONPATH= /...` so that could be why? The workaround is to already have a version of Proton installed and select it.

At the very least `faugus-launcher` is no longer crashing, so that's something.
