From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: remove use of `builtins.groupBy`
Date: Fri, 25 Oct 2024 21:00:35 +0000
Message-ID: <351163.c2438821816@nixpkgs.nixlore.dev>
In-Reply-To: <351163@nixpkgs.nixlore.dev>
References: <351163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351163#issuecomment-2438821816
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs technically supports nix 2.3, but the groupBy builtin was only introduced in nix 2.5. This should ensure backwards compatibility

Please add this useful info to the commit message.
