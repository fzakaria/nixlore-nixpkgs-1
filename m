From: "jtszalay" <jtszalay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_bazel=5F7_7.1.2_=E2=86=92_7.3.x?=
Date: Mon, 19 Aug 2024 18:03:10 +0000
Message-ID: <318833.c2297136386@nixpkgs.nixlore.dev>
In-Reply-To: <318833@nixpkgs.nixlore.dev>
References: <318833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318833#issuecomment-2297136386
X-GitHub-Login: jtszalay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:ohno:
```
2024-08-19 19:26:50 UTC	error: hash mismatch in fixed-output derivation '/nix/store/vz0d58c3j2f1vk592k53l3z3ia3i6izf-bazel_deps.drv':
2024-08-19 19:26:50 UTC	         specified: sha256-acZOeHBHchotsEG51WfpgR7MGJze88xwnON/DE9IlSo=
2024-08-19 19:26:50 UTC	            got:    sha256-+ux/l+IDIZ8VJ7l48u2iJ7DTLt8CasLPW2UH+TGk6LU=

2024-08-19 19:00:34 UTC	error: hash mismatch in fixed-output derivation '/nix/store/vz0d58c3j2f1vk592k53l3z3ia3i6izf-bazel_deps.drv':
2024-08-19 19:00:34 UTC	         specified: sha256-acZOeHBHchotsEG51WfpgR7MGJze88xwnON/DE9IlSo=
2024-08-19 19:00:34 UTC	            got:    sha256-QvpRBilcomdtc74OmZ5PvzZHlm21+55ayQqEk0FlIyI=
```
bazel vendor seems inconsistent
