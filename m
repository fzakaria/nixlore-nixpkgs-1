From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Fri, 07 Jun 2024 08:57:46 +0000
Message-ID: <286124.c2154400265@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2154400265
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it should always start in `/run/user/$UID` instead of `$HOME` in the context of NixOS? This sounds like possibly a better UX altogether than any of the above, no? We could drop the patch & instead wrap binary with a default `$ABDUCO_SOCKET_DIR=…` to get that behavior.
