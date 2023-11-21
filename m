From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 01:04:16 +0000
Message-ID: <264877.c1820050505@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820050505
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this PR applied, there is no longer a build-time reference either, but this then raises the question of whether the extra complexity is worth it when PyQt updates will most likely have to go through staging anyway for the foreseeable future.

Previous pyqt updates didn't go through staging. It is only due to the sip bump that many python packages are being rebuilt here, but that is not always required.
