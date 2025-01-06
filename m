From: "schradert" <schradert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gauntlet
Date: Mon, 06 Jan 2025 21:45:06 +0000
Message-ID: <364534.c2573982042@nixpkgs.nixlore.dev>
In-Reply-To: <364534@nixpkgs.nixlore.dev>
References: <364534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364534#issuecomment-2573982042
X-GitHub-Login: schradert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a draft PR, but I haven't figured out a working solution that doesn't rely on crane or an unmerged fix of cargo vendoring tooling. You can see in the patch file that I tried patching the dpi duplicate source in crates.io to match the one specified in git, but that wasn't successful.
