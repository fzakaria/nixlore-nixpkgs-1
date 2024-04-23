From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make parent dir available in fileset.fileFilter
Date: Tue, 23 Apr 2024 23:26:51 +0000
Message-ID: <306371.c2073649803@nixpkgs.nixlore.dev>
In-Reply-To: <306371@nixpkgs.nixlore.dev>
References: <306371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306371#issuecomment-2073649803
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I agree that your preferred solution (https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1839940023) is a better fit. To be clear, for my needs it will still have the same performance since I am already in a situation where I need to recurse through all files, but that API seems harder to accidentally misuse.
