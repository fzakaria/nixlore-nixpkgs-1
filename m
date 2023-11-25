From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix samba-tool
Date: Sat, 25 Nov 2023 21:50:49 +0000
Message-ID: <269643.r1749239279@nixpkgs.nixlore.dev>
In-Reply-To: <269643@nixpkgs.nixlore.dev>
References: <269643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269643#pullrequestreview-1749239279
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oops sorry :)
Indeed, the `samba-tool` utility is included in `sambaFull`.

`sambaFull` build OK on x86_64-linux
`samba-tool` runs without any problem and same for `samba-tool domain provision` (the "markdown module not found error" don't appear anymore).

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
