From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken behaviour with fetchpatch extraPrefix parameter
Date: Fri, 19 Jan 2024 16:21:12 +0000
Message-ID: <282088.c1900712661@nixpkgs.nixlore.dev>
In-Reply-To: <282088@nixpkgs.nixlore.dev>
References: <282088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282088#issuecomment-1900712661
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `extraPrefix` prepends a prefix to all paths; you're looking for `relative`.

How can I setup a patch to patch files inside some folder?

In this case the patch is rooted at the folder I am passing in extraPrefix.
