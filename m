From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild policy for tiny packages is unclear
Date: Tue, 13 Feb 2024 11:52:38 +0000
Message-ID: <288515.c1941334866@nixpkgs.nixlore.dev>
In-Reply-To: <288515@nixpkgs.nixlore.dev>
References: <288515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288515#issuecomment-1941334866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the misunderstanding is due to the surprise that generally our current Hydra most of the time seems bottle-necked on compressing the results, not on building stuff.
