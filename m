From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: switch to binary launcher
Date: Mon, 07 Oct 2024 14:05:40 +0000
Message-ID: <346502.c2397033428@nixpkgs.nixlore.dev>
In-Reply-To: <346502@nixpkgs.nixlore.dev>
References: <346502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346502#issuecomment-2397033428
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching over to `autoPatchelfHook` resolved the library crash but caused it to fail finding fontconfig, still looking into that.
