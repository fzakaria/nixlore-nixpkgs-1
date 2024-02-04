From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: fix cross-compile: add python3 to nativeBuildInputs
Date: Sun, 04 Feb 2024 12:55:10 +0000
Message-ID: <286210.r1861421434@nixpkgs.nixlore.dev>
In-Reply-To: <286210@nixpkgs.nixlore.dev>
References: <286210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286210#pullrequestreview-1861421434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Probably used for [mm-mkenums](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/main/build-aux/mm-mkenums) and on non-cross, it gets Python from `nativeCheckInputs`.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
