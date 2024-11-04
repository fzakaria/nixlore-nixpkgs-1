From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: move `patchPhase` to `postPatch`, fix `installCheck` problem
Date: Mon, 04 Nov 2024 10:20:25 +0000
Message-ID: <353573.c2454323676@nixpkgs.nixlore.dev>
In-Reply-To: <353573@nixpkgs.nixlore.dev>
References: <353573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353573#issuecomment-2454323676
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A priori username could be taken from `$USER` which is not likely to be set within a build? Even if it is set, `/home/` is not what this code expects. Does setting `$HOME` to something writeable change the situation?
