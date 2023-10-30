From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitue-all-files: Change the separator from \0 to \n.
Date: Mon, 30 Oct 2023 03:12:08 +0000
Message-ID: <263834.c1784407772@nixpkgs.nixlore.dev>
In-Reply-To: <263834@nixpkgs.nixlore.dev>
References: <263834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263834#issuecomment-1784407772
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still valid, as at least in my shell, anything from `"\\0"` to `"\\0000"` will all be considered as NUL, i.e. up to 3 leading zeros can get stripped from filenames.

We just need a better way to express NUL here.
