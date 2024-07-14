From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Sun, 14 Jul 2024 09:55:14 +0000
Message-ID: <320528.c2227286444@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2227286444
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just found out that the 20s delta we see here is caused by just ~300 packages. This means an average of **76.67ms** for each `Cargo.lock` in Nixpkgs. Quite a lot if you ask me.

More details about the problem with `Cargo.lock` in Nixpkgs at https://github.com/NixOS/nixpkgs/issues/327063
