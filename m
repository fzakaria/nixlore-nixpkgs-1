From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: j4-dmenu-desktop
Date: Tue, 16 Jan 2024 08:27:35 +0000
Message-ID: <281272.c1893269029@nixpkgs.nixlore.dev>
In-Reply-To: <281272@nixpkgs.nixlore.dev>
References: <281272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281272#issuecomment-1893269029
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue regarding the fact that `gcc13` no longer has `<cstdint>` as a default include.
I'll open a PR with a fix
