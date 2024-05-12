From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sun, 12 May 2024 18:43:34 +0000
Message-ID: <267064.c2106340878@nixpkgs.nixlore.dev>
In-Reply-To: <267064@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#issuecomment-2106340878
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on darwin (aarch64/M2)

[out.txt](https://github.com/NixOS/nixpkgs/files/15287317/out.txt)

If that can't be fixed, the platforms should be limited to linux instead of unix
