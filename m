From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook adds incorrect rpath dependency on packaged libc outputs
Date: Tue, 27 Aug 2024 16:03:50 +0000
Message-ID: <333710.c2312965919@nixpkgs.nixlore.dev>
In-Reply-To: <333710@nixpkgs.nixlore.dev>
References: <333710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333710#issuecomment-2312965919
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/332617
