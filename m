From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zeek 6.0.2 on Darwin aarch64
Date: Tue, 19 Mar 2024 01:58:29 +0000
Message-ID: <289960.c2005602833@nixpkgs.nixlore.dev>
In-Reply-To: <289960@nixpkgs.nixlore.dev>
References: <289960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289960#issuecomment-2005602833
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zeek` has been patched to build on darwin in #277538, available in `nixpkgs-unstable`. As 6.1.0 is a breaking release we can't port this change automatically. I would recommend using the current zeek release from the unstable channel at least until the next stable nixpkgs release 24.05. If this isn't possible and zeek 6.0.2 is required please let us know and we can backport this change to nixpkgs 23.11
