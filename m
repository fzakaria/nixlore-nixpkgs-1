From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: enable more arm drivers on x86, improve customizability
Date: Tue, 15 Jul 2025 08:54:26 +0000
Message-ID: <423663.c3072765471@nixpkgs.nixlore.dev>
In-Reply-To: <423663@nixpkgs.nixlore.dev>
References: <423663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423663#issuecomment-3072765471
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've been running the x86 32-bit/64-bit builds of Freedreno for months with FEX (x86 emulator for aarch64 devices) for at least a year and it's working really well.

The mentioned support for directly using the host drivers has wide compatibility but fundamentally can't work with Steam's embedded web framework, so the requirement for an x86 GL driver is unlikely to go away on aarch64 platforms in the foreseeable future.
