From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Wed, 13 Dec 2023 07:18:54 +0000
Message-ID: <273641.c1853385510@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#issuecomment-1853385510
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once you change anything about a fetcher, you'll need to also change the hash (only 1 character, or just set the hash as an empty string) to make nix realise that there's a new thing to download, it will say that you got a hash mismatch, but will say what the right one would be.

However the patch doesn't work on that older version, and there's also a qtscript dependency.

I will take a look at this later today, to figure out how to handle the fact that people might not want to use the latest version.
