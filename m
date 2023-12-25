From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: apply patch for CVE-2023-48795
Date: Mon, 25 Dec 2023 08:15:51 +0000
Message-ID: <275641.c1868845263@nixpkgs.nixlore.dev>
In-Reply-To: <275641@nixpkgs.nixlore.dev>
References: <275641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275641#issuecomment-1868845263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These rebuild `*-darwin` stdenvs and thus all darwin packages.  It will take time, i.e. can't do direct `-next` merges.  (I considered this for `staging-next-23.05` right now &ndash; and dismissed.)
