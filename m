From: "MaxCan-Code" <MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyalog: update to 19.0.48928
Date: Sat, 23 Mar 2024 03:34:23 +0000
Message-ID: <297932.c2016329319@nixpkgs.nixlore.dev>
In-Reply-To: <297932@nixpkgs.nixlore.dev>
References: <297932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297932#issuecomment-2016329319
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your PR looks better, thanks! I added what was needed to work for me since I use Dyalog on a daily basis

`libxkbcommon` was needed with `gtk2`, but no longer needed with `gtk3`
