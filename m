From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Mon, 19 Aug 2024 00:28:56 +0000
Message-ID: <334924.c2295460081@nixpkgs.nixlore.dev>
In-Reply-To: <334924@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#issuecomment-2295460081
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan: what about adding this as `passthru.breakpointHook` on the `tmate` derivation, so that it's not in the stdenv and is more easily discoverable for those that use `tmate`?
