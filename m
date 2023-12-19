From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: add relro to the list of disabled hardening flags
Date: Tue, 19 Dec 2023 16:15:00 +0000
Message-ID: <275442.c1863068393@nixpkgs.nixlore.dev>
In-Reply-To: <275442@nixpkgs.nixlore.dev>
References: <275442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275442#issuecomment-1863068393
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it aarch64-only issue?

Indeed, I don't see any such warnings in the x86_64-linux build log.

However, if you look at the change I made, most of the hardening flags are disabled for the kernel already, and I'm just adding one more to the pile.
