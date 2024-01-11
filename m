From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Thu, 11 Jan 2024 17:38:35 +0000
Message-ID: <280260.c1887655303@nixpkgs.nixlore.dev>
In-Reply-To: <280260@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#issuecomment-1887655303
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some further testing locally and I'm getting issues involving an unpatched python3 executable, do not merge this.

EDIT: It seems like the embedded Python binaries are now dynamically linked and reference `/lib64/ld-linux-x86-64.so.2`. Currently talking with the maintainer about how to fix this.
