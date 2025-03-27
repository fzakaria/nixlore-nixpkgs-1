From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: jemalloc
Date: Thu, 27 Mar 2025 08:05:18 +0000
Message-ID: <380852.c2757072672@nixpkgs.nixlore.dev>
In-Reply-To: <380852@nixpkgs.nixlore.dev>
References: <380852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380852#issuecomment-2757072672
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately that doesn't appear to have fixed the issue: https://reproducible.nixos.org/diffoscope/jemalloc-fedcba/. It produces the same output when I build it twice locally, but different from what was built on Hydra.
