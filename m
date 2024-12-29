From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: raptor
Date: Sun, 29 Dec 2024 09:51:54 +0000
Message-ID: <368134.c2564670491@nixpkgs.nixlore.dev>
In-Reply-To: <368134@nixpkgs.nixlore.dev>
References: <368134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368134#issuecomment-2564670491
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The affected version of `raptor` is `1.4.21`, which is about 15 years old at the moment and needed a much older version of `libxml2`.

Once my PR for ardour 8 gets merged, only ardour 7 and sonic-visualiser will still depend on raptor1. Without having checked, I still believe that at least sonic-visualiser should be able to build with raptor2.
