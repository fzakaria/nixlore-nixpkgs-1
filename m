From: "vigneshpai2003" <vigneshpai2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update riseup-vpn: 0.21.11 -> 0.24.5-unstable-2024-07-08
Date: Wed, 17 Jul 2024 07:01:04 +0000
Message-ID: <327838.c2232574128@nixpkgs.nixlore.dev>
In-Reply-To: <327838@nixpkgs.nixlore.dev>
References: <327838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327838#issuecomment-2232574128
X-GitHub-Login: vigneshpai2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.qrc` file needs to manually added because `qmake` (located at `qtbase/bin`) searches for the `qmlcachegen` binary in `qtbase/libexec` while the binary is located in `qtdeclarative/libexec`. Hence this particular `.qrc` file cannot be built automatically. If anyone know how to fix this in qt6, please let me know.

For now, the hack of adding the `.qrc` file manually does the job.
