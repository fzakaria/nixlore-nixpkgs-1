From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Mon, 09 Dec 2024 20:56:26 +0000
Message-ID: <362525.c2529429249@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2529429249
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, test this with a clean state. It's possible for states to exist that work with 24.05 but not newer.

Ideally build your config as a VM (`build-vm`) and try to repro there. If you can still repro, unconfigure things until it works and then you know the culprit.
