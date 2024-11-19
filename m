From: "otisdog8" <otisdog8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kvantum theming broken on qt5
Date: Tue, 19 Nov 2024 16:55:34 +0000
Message-ID: <355277.c2486252721@nixpkgs.nixlore.dev>
In-Reply-To: <355277@nixpkgs.nixlore.dev>
References: <355277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355277#issuecomment-2486252721
X-GitHub-Login: otisdog8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is an upstream issue. In the NixOS build process we currently apply a patch that adds logic to search XDG, but because qt5 got refactored into a separate folder the patch no longer gets applied.
