From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dd_rescue
Date: Mon, 30 Dec 2024 14:56:33 +0000
Message-ID: <368282.c2565586613@nixpkgs.nixlore.dev>
In-Reply-To: <368282@nixpkgs.nixlore.dev>
References: <368282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368282#issuecomment-2565586613
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably fall-out from the GCC14 update and it's probably just missing an explicit inclusion of a header that was previously included implicitly.

A patch might be trivial.
