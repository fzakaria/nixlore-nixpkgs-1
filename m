From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Mon, 12 May 2025 21:27:07 +0000
Message-ID: <406535.c2874178425@nixpkgs.nixlore.dev>
In-Reply-To: <406535@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#issuecomment-2874178425
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds like it's something in a similar realm to #317663.

Yeah, good point -- though this is obviously not *the* solution, just a footgun remover. (Though I really do want to stop people from using `finalAttrs.version` like that, maybe some day it'll come to fruition.)
