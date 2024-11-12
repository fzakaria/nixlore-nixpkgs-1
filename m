From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-launcher: init at 7.8.0
Date: Tue, 12 Nov 2024 20:56:13 +0000
Message-ID: <321115.c2471564438@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115#issuecomment-2471564438
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow forgot about the issue — sorry about that! I think this might be a quirk when it's compiled under Flatpak mode and I'll have to look into it more

EDIT: [Yup.](https://gitlab.com/parallel-launcher/parallel-launcher/-/blob/master/src/polyfill/base-directory.cpp?ref_type=heads#L135)
