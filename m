From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seclists: add archiveExtract option
Date: Mon, 29 Jul 2024 17:25:29 +0000
Message-ID: <329917.c2256496240@nixpkgs.nixlore.dev>
In-Reply-To: <329917@nixpkgs.nixlore.dev>
References: <329917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329917#issuecomment-2256496240
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Zip-Bombs` archives must be excluded because of their nature. Furthermore the ones in `File-Names` and `Zip-Traversal` it is better we don't extract them because, for example, at "Zip-Traversal", they could have a `../index.php` that will be extracted on a parent directory. These archives should be kept here as zipped. I will unzip the remaining ones.
