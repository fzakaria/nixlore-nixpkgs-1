From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: switch elfutils in for abandoned libelf
Date: Fri, 01 Mar 2024 06:57:18 +0000
Message-ID: <292250.c1972615897@nixpkgs.nixlore.dev>
In-Reply-To: <292250@nixpkgs.nixlore.dev>
References: <292250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292250#issuecomment-1972615897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder... has anyone looked into *why* it was in the steam env?  I thought it was about _binary_ compatibility with some stuff and this changes SONAME of the lib, so **if** it was about more than mesa, I expect it would break now.
