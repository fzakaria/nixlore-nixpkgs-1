From: "michaelvl" <michaelvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.4 -> 0.17.1
Date: Mon, 17 Mar 2025 17:04:56 +0000
Message-ID: <390325.c2730262347@nixpkgs.nixlore.dev>
In-Reply-To: <390325@nixpkgs.nixlore.dev>
References: <390325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390325#issuecomment-2730262347
X-GitHub-Login: michaelvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NickCao , unfortunately `ko` tests does not pass using `buildGoModule` - and that may also be what the comment in line 3 hints at. I'm not sure what the problem might be, however, since `ko` invokes `go` as part of a build it might be related to that.
