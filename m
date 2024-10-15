From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lime3ds
Date: Tue, 15 Oct 2024 23:41:23 +0000
Message-ID: <348891.c2415349236@nixpkgs.nixlore.dev>
In-Reply-To: <348891@nixpkgs.nixlore.dev>
References: <348891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348891#issuecomment-2415349236
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with the ffmpeg version, the latest version in nixpkgs is 7.0.2, too new. I'll open a PR to downgrade to ffmpeg_6, this fixes the build.
