From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf: unconditionally apply autoreconfHook
Date: Thu, 07 Dec 2023 20:29:52 +0000
Message-ID: <271470.c1846064526@nixpkgs.nixlore.dev>
In-Reply-To: <271470@nixpkgs.nixlore.dev>
References: <271470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271470#issuecomment-1846064526
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using elf-dissector, which probably uses this dependency often internally. And that seems to work fine. So I have a hunch this won't cause (much) issues.
