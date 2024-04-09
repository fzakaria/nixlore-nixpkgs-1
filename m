From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootik: init at 0.9.6
Date: Tue, 09 Apr 2024 14:13:45 +0000
Message-ID: <302053.c2045285742@nixpkgs.nixlore.dev>
In-Reply-To: <302053@nixpkgs.nixlore.dev>
References: <302053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302053#issuecomment-2045285742
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `doCheck = !(stdenv.isDarwin && stdenv.isAarch64)`
