From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: 3.8.3 -> 3.8.4 (medium security)
Date: Fri, 22 Mar 2024 06:54:22 +0000
Message-ID: <297657.c2014467404@nixpkgs.nixlore.dev>
In-Reply-To: <297657@nixpkgs.nixlore.dev>
References: <297657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297657#issuecomment-2014467404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do this first.  I'd prefer not to change the set of linked-in libraries on stable (23.11), as it could interact with anything that uses gnutls.
