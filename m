From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxel: init at 2.0.7
Date: Mon, 25 Dec 2023 01:08:37 +0000
Message-ID: <276354.c1868637818@nixpkgs.nixlore.dev>
In-Reply-To: <276354@nixpkgs.nixlore.dev>
References: <276354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276354#issuecomment-1868637818
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, according to OfBorg, it compiles on darwin.

I just realized I used buildPythonPackage instead of buildPythonApplication
