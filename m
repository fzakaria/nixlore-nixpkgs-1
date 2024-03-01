From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: do not run check_now test
Date: Fri, 01 Mar 2024 08:27:43 +0000
Message-ID: <292480.c1972735747@nixpkgs.nixlore.dev>
In-Reply-To: <292480@nixpkgs.nixlore.dev>
References: <292480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292480#issuecomment-1972735747
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

23.11 still has `doCheck = false;` and thus isn't affected.
