From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Mon, 05 May 2025 02:30:32 +0000
Message-ID: <404240.c2849760904@nixpkgs.nixlore.dev>
In-Reply-To: <404240@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#issuecomment-2849760904
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to the issue description, but [compiler memory models are so back](https://en.wikipedia.org/wiki/Intel_Memory_Model#Memory_models). 🎊 Real mode returns with -fpic vs. -fPIC, but on ARM this time.
