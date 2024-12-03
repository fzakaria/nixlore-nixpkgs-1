From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: include pciutils as a dependency
Date: Tue, 03 Dec 2024 11:14:21 +0000
Message-ID: <361261.c2514254552@nixpkgs.nixlore.dev>
In-Reply-To: <361261@nixpkgs.nixlore.dev>
References: <361261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361261#issuecomment-2514254552
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I thought we could package neowofetch separately to help removing neofetch later, but hyfetch will drop neofetch in the next release (https://github.com/hykilpikonna/hyfetch?tab=readme-ov-file#1990). We'd better just wrap it.
