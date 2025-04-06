From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] wafHook: run waf without explicit python interpreter
Date: Sun, 06 Apr 2025 20:24:13 +0000
Message-ID: <396641.c2781636046@nixpkgs.nixlore.dev>
In-Reply-To: <396641@nixpkgs.nixlore.dev>
References: <396641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396641#issuecomment-2781636046
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the hook should `patchShebangs` the file automatically before executing it?
