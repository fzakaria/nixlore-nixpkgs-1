From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 08:48:50 +0000
Message-ID: <350654.c2431342929@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2431342929
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is also why I am not too thrilled about this change. I would prefer to keep the `ruff` "tool" decoupled from downstream python packages. We want to avoid adding dependencies to prevent slowing down updates.

I'm not sure I understand the problem you describes. 
What the difference you see if the downstream python package depends on ruff python wrapper instead of directly on ruff?
