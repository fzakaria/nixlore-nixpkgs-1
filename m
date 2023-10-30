From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Mon, 30 Oct 2023 01:25:36 +0000
Message-ID: <264175.c1784335266@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175#issuecomment-1784335266
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] make it work with pytest-xdist
>   - tests break when applied to pynetdicom along with pytest-xdist

Does pytest-xdist break tests, even if we leave existing disabledTests in place?
If this problem could be solved, it would be nice if it could be integrated into pytestCheckHook itself.
