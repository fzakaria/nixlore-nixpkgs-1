From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Mon, 06 Nov 2023 12:49:36 +0000
Message-ID: <265014.c1794746010@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1794746010
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied a patches that fixes the crash for me: https://github.com/NixOS/nixpkgs/pull/265846
