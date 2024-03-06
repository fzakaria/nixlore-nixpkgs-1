From: "jooooscha" <jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout not set after updating to 23.11
Date: Wed, 06 Mar 2024 18:37:21 +0000
Message-ID: <276086.c1981543905@nixpkgs.nixlore.dev>
In-Reply-To: <276086@nixpkgs.nixlore.dev>
References: <276086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276086#issuecomment-1981543905
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else does have the same problem:

It was caused by the pantheon greeter update to 7.0.0, which I had enabled for lightdm.
Disabling pantheon fixed the issue.

I did not investigate, why the update caused this issue.
