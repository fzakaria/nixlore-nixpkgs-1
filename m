From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.2.3 -> 1.3.0
Date: Sun, 19 Nov 2023 21:37:42 +0000
Message-ID: <268583.c1817985309@nixpkgs.nixlore.dev>
In-Reply-To: <268583@nixpkgs.nixlore.dev>
References: <268583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268583#issuecomment-1817985309
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patch should not be needed any more. IIRC, this was meant to fix build of fwupd, which had been passing multiple variables to `define_variable`, when Meson suddenly started rejecting that, where it previously silently ignored it. I believe fwupd has since fixed the build script.
