From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.8 -> 4.4.0
Date: Wed, 09 Jul 2025 14:40:19 +0000
Message-ID: <414502.c3052926179@nixpkgs.nixlore.dev>
In-Reply-To: <414502@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502#issuecomment-3052926179
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks from me, too. Is backporting to 25.05 an option here?

Nope, usually we'd only backport the minor releases. As Mastodon has a very comfortable policy for backporting security fixes we can offer the increased stability to users of the module.
