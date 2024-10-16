From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.6.0 -> 0.7.1
Date: Wed, 16 Oct 2024 18:59:31 +0000
Message-ID: <289608.c2417682797@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608#issuecomment-2417682797
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have enabled:

>  outputs = [ "dev" "out" ]; # Saves on closure size

>  strictDeps = true; # Aids in cross compiling
