From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Wed, 13 Aug 2025 14:12:56 +0000
Message-ID: <387158.c3184108329@nixpkgs.nixlore.dev>
In-Reply-To: <387158@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#issuecomment-3184108329
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the topic of wrong library names: why does it work with `LD_LIBRARY_PATH` then? Shouldn't it also fail, because the name of the library isn't correct?
