From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fcitx5-*: build for both qt versions
Date: Thu, 29 Feb 2024 18:21:20 +0000
Message-ID: <279683.c1971704357@nixpkgs.nixlore.dev>
In-Reply-To: <279683@nixpkgs.nixlore.dev>
References: <279683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279683#issuecomment-1971704357
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only one remained to be converted is `fcitx5-configtool`, since it provides kcm modules thus has to use the same qt version as the plasma version in use.
