From: "jdtsmith" <jdtsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable native compilation on Darwin
Date: Mon, 26 May 2025 12:38:35 +0000
Message-ID: <401160.c2909605530@nixpkgs.nixlore.dev>
In-Reply-To: <401160@nixpkgs.nixlore.dev>
References: <401160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401160#issuecomment-2909605530
X-GitHub-Login: jdtsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it seems like native compilation shouldn’t have such a huge impact on performance as to not make this worth it as a temporary hack to unblock security fixes and give us more time to sort out a proper solution.

On Apple Silicon, native compilation provides a >2.5x boost to elisp execution speed.  While not noticeable for normal editing, hard to go without for some complex packages, like demanding LSP processes, magit, etc.
