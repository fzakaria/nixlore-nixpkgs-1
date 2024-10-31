From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: fix build
Date: Thu, 31 Oct 2024 11:48:07 +0000
Message-ID: <352340.c2449660581@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340#issuecomment-2449660581
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa  Was there some time pressure I was not aware of or why got this merged without further discussion? :laughing: 

@Bot-wxt1221  I think following upstream and simply adding `python3Packages.distutils` to `buildInputs` instead of diverging from them with a local patch would have been the better solution but I guess it works :man_shrugging:
