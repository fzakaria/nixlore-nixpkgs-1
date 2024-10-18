From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Fri, 18 Oct 2024 07:10:21 +0000
Message-ID: <343204.c2421609223@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2421609223
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, same issue.

As it turns out, this is actually caused by the rebase onto a newer nixpkgs. When I backport the working PR's commits (eccba9f87bfd5bb44ae4de0068b399545669931a) onto unstable, it also doesn't work anymore.
