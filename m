From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: 23.360.11 -> 24.004.60
Date: Sun, 14 Jan 2024 17:27:27 +0000
Message-ID: <280939.c1891012271@nixpkgs.nixlore.dev>
In-Reply-To: <280939@nixpkgs.nixlore.dev>
References: <280939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280939#issuecomment-1891012271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff, the only weird thing I noticed is the [call to fontconfig on FHS path](https://gitlab.freedesktop.org/plymouth/plymouth/-/compare/23.360.11...24.004.60?from_project_id=837&straight=false#1c7539d88a4c0699a1a29986f5d5fb6b693fb0f4) but that did not come from this release:

- introduced label-ft plugin: https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/58f4d4f47c52a64c8dbb3cd7257d15f78c2227f4
- added monospace font to label-freetype: https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/cc5e07c6d0278c14fff2fde5b9cc63913419810e
