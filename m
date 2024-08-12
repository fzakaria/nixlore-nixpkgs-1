From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd
Date: Mon, 12 Aug 2024 13:05:02 +0000
Message-ID: <333946.c2283933323@nixpkgs.nixlore.dev>
In-Reply-To: <333946@nixpkgs.nixlore.dev>
References: <333946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333946#issuecomment-2283933323
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on my machine on both current master (`25e9685b9aaf0ea1b3654a1909711399a3b0020f`) and `68c9ed8bbed9dfce253cc91560bf9043297ef2fe`.
But your build and 2 builds on hydra in the past month failed on same test:
https://hydra.nixos.org/build/268452290
https://hydra.nixos.org/build/264762179

Seems to be this issue:
https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/129
and `test_removal_during_enroll` is just flaky.
