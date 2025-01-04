From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: fix fhsenv version
Date: Sat, 04 Jan 2025 12:59:46 +0000
Message-ID: <363168.c2571281427@nixpkgs.nixlore.dev>
In-Reply-To: <363168@nixpkgs.nixlore.dev>
References: <363168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363168#issuecomment-2571281427
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this broke the package and introduced infinite recursion in wrappers.
