From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra likely due to pkg-config on Darwin
Date: Fri, 11 Oct 2024 22:15:03 +0000
Message-ID: <346425.c2408186005@nixpkgs.nixlore.dev>
In-Reply-To: <346425@nixpkgs.nixlore.dev>
References: <346425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346425#issuecomment-2408186005
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out the issue was in the configure script of `rPackages.terra`  see https://github.com/NixOS/nixpkgs/pull/344498#issuecomment-2407292524

the original fix I PR'd turned out to be the good one after all, thanks for the help!
