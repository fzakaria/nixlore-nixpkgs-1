From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch CVE-2025-4947 and CVE-2025-5025 for WolfSSL backend
Date: Wed, 28 May 2025 15:46:07 +0000
Message-ID: <411667.c2916820935@nixpkgs.nixlore.dev>
In-Reply-To: <411667@nixpkgs.nixlore.dev>
References: <411667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411667#issuecomment-2916820935
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we usually backport curl minor versions? I think this patch still makes sense to avoid a mass rebuild and fix the issue if we follow it up with the minor version bump directly afterwards, just so the vuln is patched.
