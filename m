From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add devicetree support
Date: Wed, 25 Jun 2025 21:44:33 +0000
Message-ID: <396334.r2959756496@nixpkgs.nixlore.dev>
In-Reply-To: <396334@nixpkgs.nixlore.dev>
References: <396334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396334#pullrequestreview-2959756496
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this makes sense. The point of the ISO is to be a generic installer, not tailored to any particular device. What we really want is some kind of boot-time selection logic to pick the right DTB at runtime. [But that's very difficult to do smartly right now](https://samuel.dionne-riel.com/blog/2024/12/05/dtb-loading-is-harder-than-it-looks.html)
