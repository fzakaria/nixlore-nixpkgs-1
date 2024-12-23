From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Mon, 23 Dec 2024 21:08:11 +0000
Message-ID: <367739.c2560298636@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2560298636
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix is to not use `finalAttrs.src` in meta.

Pretty strongly agree with this.
