From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: offline help doesn't get added.
Date: Sun, 24 Dec 2023 10:02:09 +0000
Message-ID: <276400.c1868479125@nixpkgs.nixlore.dev>
In-Reply-To: <276400@nixpkgs.nixlore.dev>
References: <276400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276400#issuecomment-1868479125
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I think this should fix it (haven't tested the full build yet): https://github.com/NixOS/nixpkgs/pull/276434 .
