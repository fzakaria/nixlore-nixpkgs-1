From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsnes: fix build against zlib-1.3
Date: Thu, 02 Nov 2023 15:18:21 +0000
Message-ID: <263444.c1790940211@nixpkgs.nixlore.dev>
In-Reply-To: <263444@nixpkgs.nixlore.dev>
References: <263444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263444#issuecomment-1790940211
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was too eager trying to fix bounds access in `fortify3.patch`. Proposed the amendment: https://github.com/NixOS/nixpkgs/pull/265039
