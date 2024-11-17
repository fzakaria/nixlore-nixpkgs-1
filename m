From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.autosub: init at 2021-06-29
Date: Sun, 17 Nov 2024 16:48:05 +0000
Message-ID: <356158.c2481366847@nixpkgs.nixlore.dev>
In-Reply-To: <356158@nixpkgs.nixlore.dev>
References: <356158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356158#issuecomment-2481366847
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Encapsulation.
> lib.getExe will pick the executable from `outputBin`. And `outputBin` can assume different paths according to the derivation, especially in split outputs.

Thanks for the kind explanation, I changed it to use `lib.getExe'`.
