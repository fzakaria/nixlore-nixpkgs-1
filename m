From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: don't make first output conditional if build statically
Date: Thu, 29 Aug 2024 12:39:56 +0000
Message-ID: <336884.c2317539364@nixpkgs.nixlore.dev>
In-Reply-To: <336884@nixpkgs.nixlore.dev>
References: <336884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336884#issuecomment-2317539364
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336884 -p nixStatic -p nixVersions.latest` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- nixStatic
- nixStatic.dev (nixStatic.dev.dev ,nixStatic.dev.doc ,nixStatic.dev.man)
- nixStatic.doc (nixStatic.doc.dev ,nixStatic.doc.doc ,nixStatic.doc.man)
- nixStatic.man (nixStatic.man.dev ,nixStatic.man.doc ,nixStatic.man.man)
- nixVersions.latest
- nixVersions.latest.debug (nixVersions.latest.debug.debug ,nixVersions.latest.debug.dev ,nixVersions.latest.debug.doc ,nixVersions.latest.debug.man)
- nixVersions.latest.dev (nixVersions.latest.dev.debug ,nixVersions.latest.dev.dev ,nixVersions.latest.dev.doc ,nixVersions.latest.dev.man)
- nixVersions.latest.doc (nixVersions.latest.doc.debug ,nixVersions.latest.doc.dev ,nixVersions.latest.doc.doc ,nixVersions.latest.doc.man)
- nixVersions.latest.man (nixVersions.latest.man.debug ,nixVersions.latest.man.dev ,nixVersions.latest.man.doc ,nixVersions.latest.man.man)
