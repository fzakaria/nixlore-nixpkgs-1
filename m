From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] electron{,-bin}: add passthru.dist attribute and use treewide
Date: Sun, 30 Jun 2024 11:15:47 +0000
Message-ID: <313442.c2198526124@nixpkgs.nixlore.dev>
In-Reply-To: <313442@nixpkgs.nixlore.dev>
References: <313442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313442#issuecomment-2198526124
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this probably is out of the scope of this PR, but I think we should decide on what is the preferred way of dealing with Linux when also supporting Darwin:

having extra logic in place to avoid creating a local copy of the electron dist directory on linux, since we don't need a writable directory there
*or*
to have it always be copied

Maybe I could start a tracking issue about Darwin support for electron apps and discuss there.
