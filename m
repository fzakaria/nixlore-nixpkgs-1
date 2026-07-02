From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.build.images.kexec: unbreak
Date: Thu, 02 Jul 2026 03:57:06 +0000
Message-ID: <410511.c4862055441@nixpkgs.nixlore.dev>
In-Reply-To: <410511@nixpkgs.nixlore.dev>
References: <410511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410511#issuecomment-4862055441
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't maintain the kexec stuff, so I'm not sure why my review was requested. I don't understand what problem is being solved here, I have not seen any bug report that what we had was broken, and I'm not sure why you'd want to remove the logic that makes sure `kexecScript`'s runtime closure is available in the tarball.
