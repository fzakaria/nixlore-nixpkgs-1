From: "Iorvethe" <Iorvethe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krohnkite: 0.8.2 -> 0.9.7
Date: Wed, 27 Nov 2024 20:15:02 +0000
Message-ID: <324903.c2504704279@nixpkgs.nixlore.dev>
In-Reply-To: <324903@nixpkgs.nixlore.dev>
References: <324903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324903#issuecomment-2504704279
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can close this MR, as another package for `krohnkite` was created for Plasma 6 (#340606) and the version here is not backwards compatible. This would allow the Plasma 5 version (0.8.2) to still be installable along the Plasma 6 one (0.9.8.3). I will close the linked issue as completed
