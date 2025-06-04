From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Wed, 04 Jun 2025 01:21:43 +0000
Message-ID: <381789.c2937965820@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2937965820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count) (Part 2) is the best written guidance we have on module design, and if you want to review modules I suggest studying that.
> 
> I hereby ask for a revert, and might do so myself if someone seconds that request.

I agree that any new options should follow our RFCs, that's what they're for.
Thus I second your revert request.
