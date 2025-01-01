From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 8.14 -> 8.15
Date: Wed, 01 Jan 2025 12:33:07 +0000
Message-ID: <360765.c2566990130@nixpkgs.nixlore.dev>
In-Reply-To: <360765@nixpkgs.nixlore.dev>
References: <360765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360765#issuecomment-2566990130
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If both this and #365194 fail to build on Darwin (sorry I don't have a Apple device and can't test them myself; and Ofberg has dead), `racket[-minimal]` should be marked broken on Darwin as it updates.
