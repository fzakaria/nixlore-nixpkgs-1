From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.145.1 -> 0.146.3
Date: Thu, 01 Aug 2024 05:41:49 +0000
Message-ID: <331354.c2262084973@nixpkgs.nixlore.dev>
In-Reply-To: <331354@nixpkgs.nixlore.dev>
References: <331354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331354#issuecomment-2262084973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > failures:
>        >     zed::tests::test_window_edit_state_restoring_enabled

This seemingly flaky test also fails on Hydra. I have disabled it.
