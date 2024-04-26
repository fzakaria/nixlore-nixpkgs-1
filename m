From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 12:55:43 +0000
Message-ID: <306767.c2079338983@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2079338983
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the project says its license is MIT but I'm not even sure it's legal.

It's obviously a derivative work of an unfree piece of software, so I don't really believe it can be MIT.

I think it's important for us because if we mark it as free, its source and binary will be stored and distributed on `cache.nixos.org`.

This might become a source of pain if Microsoft decides to sue the project in the future, similarly to `yuzu`.

EDIT: For reference, sm64 and shipwright upstream projects don't have a license (and I think it makes sense) and are therefore considered `unfree` by NixOS.
