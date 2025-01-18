From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanpage does not support OCR even though tesseract is installed
Date: Sat, 18 Jan 2025 07:20:14 +0000
Message-ID: <315039.c2599590383@nixpkgs.nixlore.dev>
In-Reply-To: <315039@nixpkgs.nixlore.dev>
References: <315039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315039#issuecomment-2599590383
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would still result in a rebuild. I also think my wrapper idea might not work, since we're actually trying to override `tesseract` which is needed at buildtime. So, I think the only option to prevent rebuilds would be to make something like `skanpageFull` with all languages available.
