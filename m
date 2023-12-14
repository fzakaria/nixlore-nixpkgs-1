From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.19.4 -> 0.20.2, python311Packages.transformers: 4.36.1 -> 4.36.2
Date: Thu, 14 Dec 2023 10:37:34 +0000
Message-ID: <273538.c1855599752@nixpkgs.nixlore.dev>
In-Reply-To: <273538@nixpkgs.nixlore.dev>
References: <273538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273538#issuecomment-1855599752
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping gradio seems to require a bit of work, i'll have look tonight.

In the meanwhile try either applying https://github.com/gradio-app/gradio/commit/24e048196e8f7bd309ef5c597d4ffc6ca4ed55d0 (maybe limited to `test/test_theme_sharing.py`) or disabling `test_get_theme_assets` which likely touches the network anyway.
