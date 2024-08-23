From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papilo: init at 2.3.0
Date: Fri, 23 Aug 2024 23:11:43 +0000
Message-ID: <273295.r2258206364@nixpkgs.nixlore.dev>
In-Reply-To: <273295@nixpkgs.nixlore.dev>
References: <273295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273295#pullrequestreview-2258206364
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To explain the above further, `finalAttrs.pname` should never be used in a URL (as it'd break when overriding `pname`) and `lgpl3` is deprecated in favour of the Only/Plus variants.
