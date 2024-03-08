From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Fri, 08 Mar 2024 17:52:29 +0000
Message-ID: <273998.c1986147257@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1986147257
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, known issue.
https://github.com/NixOS/nixpkgs/pull/292997 is a potential fix (at the cost of skipping all tests).
See also https://github.com/NixOS/nixpkgs/issues/285362 & https://github.com/NixOS/nixpkgs/pull/284568
