From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Mon, 06 May 2024 18:57:01 +0000
Message-ID: <302136.c2096701900@nixpkgs.nixlore.dev>
In-Reply-To: <302136@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#issuecomment-2096701900
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the mime-type mismatch is actually a 404 not found. In the old version of this package the `app.js` was not built correctly leading to nginx returning a 404 which has mime-type html resulting in the error you see. I've just tested the newest version, and it seems to be fixed.

I can confirm updating from `6.1.13` -> `6.1.15` fixes the `app.js` issue.
