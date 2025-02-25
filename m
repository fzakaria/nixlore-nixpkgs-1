From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: 1.5.0 -> 1.5.1
Date: Tue, 25 Feb 2025 13:16:01 +0000
Message-ID: <385007.c2681950475@nixpkgs.nixlore.dev>
In-Reply-To: <385007@nixpkgs.nixlore.dev>
References: <385007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385007#issuecomment-2681950475
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @genga898 @NickCao Since you have made/validated previous PR's.
> 
> I am quite busy so I will test x86 linux later, please fee free to shime in if this doesn't work for you.

You should update the vendorHash, the build fails cause of the wrong vendor hash.
