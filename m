From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Sat, 07 Dec 2024 18:15:45 +0000
Message-ID: <337548.c2525266945@nixpkgs.nixlore.dev>
In-Reply-To: <337548@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#issuecomment-2525266945
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Above push does the following:

Updated meta.mainProgram to reflect symlink.
Fixed bug introduced in fixup due to pname change.
Moved symlink creation to postInstall.
