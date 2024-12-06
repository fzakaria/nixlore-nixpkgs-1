From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Fri, 06 Dec 2024 20:26:39 +0000
Message-ID: <361573.c2524095700@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2524095700
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, thinking some more about this, perhaps it'd be better to only handle this in the NixOS module.

A few have expressed dislike for handing it as an eval warning for the package; would handling it as a NixOS warning be better?

That'd also simplify solving the issue @Ma27 just pointed out.
