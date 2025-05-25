From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Sun, 25 May 2025 12:52:35 +0000
Message-ID: <410674.c2907809005@nixpkgs.nixlore.dev>
In-Reply-To: <410674@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#issuecomment-2907809005
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The selinux situation is pretty confusing, and there is no clear documentation for packaging. The current expression in this PR builds fine and runs fine on my machine, but I am not 100% sure whether it is expected that we need to link against libselinux.
