From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: explicitly start the targets we wait for
Date: Fri, 08 Nov 2024 23:03:35 +0000
Message-ID: <354629.r2425045020@nixpkgs.nixlore.dev>
In-Reply-To: <354629@nixpkgs.nixlore.dev>
References: <354629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354629#pullrequestreview-2425045020
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good.  I suppose the reason this wasn't added before now was that we do want to ensure the units automatically (re)start when configuration is changed and that certs are renewed accordingly. In hindsight, the other assertions should make up for that.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
