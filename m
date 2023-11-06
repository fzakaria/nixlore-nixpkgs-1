From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: js8call: hamlib issues
Date: Mon, 06 Nov 2023 18:59:56 +0000
Message-ID: <265747.c1795950317@nixpkgs.nixlore.dev>
In-Reply-To: <265747@nixpkgs.nixlore.dev>
References: <265747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265747#issuecomment-1795950317
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is all looking positive. Rolled up the  changes you described in to #265897. Not seeing any runtime issues with qt so it might be to do with the vm as suggested.

Let me know if it works for you. If not, we might need to use the wsjtx hamlib fork, which I am looking at.
