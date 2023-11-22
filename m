From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qiskit-terra: fix cargo deps hash
Date: Wed, 22 Nov 2023 13:57:16 +0000
Message-ID: <269188.c1822822878@nixpkgs.nixlore.dev>
In-Reply-To: <269188@nixpkgs.nixlore.dev>
References: <269188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269188#issuecomment-1822822878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you set `disabled = pythonAtLeast "3.11"` instead of `meta.broken`? The native code has not been updated for 3.11.
