From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osgqt: init at 3.5.7
Date: Thu, 18 Apr 2024 12:56:26 +0000
Message-ID: <298326.r2008816638@nixpkgs.nixlore.dev>
In-Reply-To: <298326@nixpkgs.nixlore.dev>
References: <298326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298326#pullrequestreview-2008816638
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please migrate to `pkgs/by-name`. Using `libsForQt5.callPackage` is not needed. You can directly extract packages from `libsForQt5`
