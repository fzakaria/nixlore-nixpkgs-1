From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision: Fix WMR build
Date: Wed, 16 Oct 2024 15:39:10 +0000
Message-ID: <346572.c2417207711@nixpkgs.nixlore.dev>
In-Reply-To: <346572@nixpkgs.nixlore.dev>
References: <346572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346572#issuecomment-2417207711
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to pass the boost dependency check by replacing `pkgs.boost` with `pkgs.boost186` as Envision specifically looks for the 1.86 version of libboost_filesystem.so
