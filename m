From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/repart: Use own assertions / warnings.
Date: Thu, 15 May 2025 08:28:24 +0000
Message-ID: <406940.r2842764576@nixpkgs.nixlore.dev>
In-Reply-To: <406940@nixpkgs.nixlore.dev>
References: <406940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406940#pullrequestreview-2842764576
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> You don't have
to use `toplevel` in a repart image, so its assertions / warnings
would have been ignored in that case anyway. This way they're *always*
checked when you build an image.

I agree, this is very nice!

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
