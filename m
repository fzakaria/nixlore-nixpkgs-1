From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staging: bluez: fix build by adding pygments
Date: Mon, 22 Jan 2024 22:42:01 +0000
Message-ID: <283018.c1904957586@nixpkgs.nixlore.dev>
In-Reply-To: <283018@nixpkgs.nixlore.dev>
References: <283018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283018#issuecomment-1904957586
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at their git history, past uses of `pygments` were intentionally removed from bluez docs. Might be better to patch it out, as it'll most likely get fixed in 5.73 again anyway.
