From: "riking" <riking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Thu, 17 Apr 2025 01:07:34 +0000
Message-ID: <399014.c2811382568@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2811382568
X-GitHub-Login: riking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shipping a default of "enable frame pointers if target_uname_m != i386" seems reasonable to me.

Also, is including leaf frame pointers covered in all the existing practice? I forget if it is still omitted if a leaf function has no stack usage.
