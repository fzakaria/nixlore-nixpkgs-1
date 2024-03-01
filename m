From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-configtool: allow building with qt6
Date: Fri, 01 Mar 2024 13:28:07 +0000
Message-ID: <292519.c1973205087@nixpkgs.nixlore.dev>
In-Reply-To: <292519@nixpkgs.nixlore.dev>
References: <292519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292519#issuecomment-1973205087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcitx5-configtool is brought in by fcitx5-with-addons, we should add an parameter for selecting qt version (and corresponding option in the module)
