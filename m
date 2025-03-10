From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: fix dangling symlink
Date: Mon, 10 Mar 2025 15:52:34 +0000
Message-ID: <385240.c2711058922@nixpkgs.nixlore.dev>
In-Reply-To: <385240@nixpkgs.nixlore.dev>
References: <385240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385240#issuecomment-2711058922
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to avoid the x86 rebuilds for the fix, but would require adding extra newlines to the x86 section, I believe.
