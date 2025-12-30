From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Tue, 30 Dec 2025 15:50:51 +0000
Message-ID: <379542.c3699768829@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-3699768829
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re qemu termios2 thing: having seen no movement upstream, presumably due to the holidays, i'd say let's not block glibc 2.42 on the qemu thing. affected users can hold off from upgrading.

if it's somehow not looking like it's getting handled upstream in time for 26.05 then i'm going to start worrying
