From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch CVE-2025-4947 and CVE-2025-5025 for WolfSSL backend
Date: Wed, 28 May 2025 18:09:20 +0000
Message-ID: <411667.c2917193326@nixpkgs.nixlore.dev>
In-Reply-To: <411667@nixpkgs.nixlore.dev>
References: <411667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411667#issuecomment-2917193326
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this will rebuild all of nixpkgs if we bump curl (and this patch avoids doing so).
