From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paraview fails to start due to failing VTKNetCDF dynamic dependency
Date: Sun, 26 Nov 2023 19:32:51 +0000
Message-ID: <268961.c1826876551@nixpkgs.nixlore.dev>
In-Reply-To: <268961@nixpkgs.nixlore.dev>
References: <268961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268961#issuecomment-1826876551
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected this up to commit e86152986c6e6c563ced037c91403318d5a8b447.

Maybe related to DT_HASH, need more time to investigate
(see https://maskray.me/blog/2022-08-21-glibc-and-dt-gnu-hash)

@Ma27, any idea?
