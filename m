From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Restic_service_doesn=E2=80=99t_use_security_wrapper_binary?=
Date: Sun, 15 Sep 2024 22:28:07 +0000
Message-ID: <341999.c2351814153@nixpkgs.nixlore.dev>
In-Reply-To: <341999@nixpkgs.nixlore.dev>
References: <341999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341999#issuecomment-2351814153
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that this could reduce security risks.

It wouldn't since the restic executable would still run as root.
