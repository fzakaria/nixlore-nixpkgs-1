From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TraceFS on NixOS
Date: Mon, 10 Mar 2025 16:47:46 +0000
Message-ID: <388743.c2711218801@nixpkgs.nixlore.dev>
In-Reply-To: <388743@nixpkgs.nixlore.dev>
References: <388743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388743#issuecomment-2711218801
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an upstream systemd unit we should use for this: https://github.com/systemd/systemd/blob/main/units/sys-kernel-tracing.mount
