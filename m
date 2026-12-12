From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taglib: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 00:13:06 +0000
Message-ID: <599204.c7639702281@nixpkgs.nixlore.dev>
In-Reply-To: <599204@nixpkgs.nixlore.dev>
References: <599204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599204#issuecomment-7639702281
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212001306.x5j8umhfpgvoQIo9XC-0B-JweA8wnymsFoPjs-AuU2A@z>

`bin/taglib-config` runs on the build platform when other packages configure against taglib, so its shebang needs `patchShebangs --build $out/bin/taglib-config`, for example in `postFixup`.
