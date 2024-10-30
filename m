From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nvidia_updates_need_backported_due_to_CVE=E2=80=912024?= =?utf-8?q?=E2=80=910126?=
Date: Wed, 30 Oct 2024 22:39:36 +0000
Message-ID: <352445.c2448590594@nixpkgs.nixlore.dev>
In-Reply-To: <352445@nixpkgs.nixlore.dev>
References: <352445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352445#issuecomment-2448590594
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case the security problem can be patched by backporting https://github.com/NixOS/nixpkgs/pull/350529 and https://github.com/NixOS/nixpkgs/pull/352468. The 565 branch isn't available on the stable releases.
