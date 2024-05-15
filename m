From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fix an upstream regression in RSA certificates
Date: Wed, 15 May 2024 05:47:35 +0000
Message-ID: <311735.c2111633865@nixpkgs.nixlore.dev>
In-Reply-To: <311735@nixpkgs.nixlore.dev>
References: <311735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311735#issuecomment-2111633865
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a trap that the latest release is still kept on a version with this kind of breakage.  But maybe that's why 3.8.5 isn't mentioned on some of the usual places?  https://gnutls.org/news.html
