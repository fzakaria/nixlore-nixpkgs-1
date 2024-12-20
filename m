From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Restic_service_doesn=E2=80=99t_use_security_wrapper_binary?=
Date: Fri, 20 Dec 2024 15:44:58 +0000
Message-ID: <341999.c2557250292@nixpkgs.nixlore.dev>
In-Reply-To: <341999@nixpkgs.nixlore.dev>
References: <341999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341999#issuecomment-2557250292
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It wouldn't since the restic executable would still run as root.

AFAIUI the idea would be to run the security wrapper (which has only the necessary file capabilities) as an unprivileged user, no? Restic's documentation even has a [guide](https://restic.readthedocs.io/en/latest/080_examples.html#backing-up-your-system-without-running-restic-as-root) on how and why to do this, so unless I'm missing something, I'm voting to reopen the issue. I'd also be willing to try my hand at a patch then.
