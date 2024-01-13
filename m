From: "dilyanpalauzov" <dilyanpalauzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.12.3 -> 2.12.3-unstable-2023-12-14
Date: Sat, 13 Jan 2024 14:48:11 +0000
Message-ID: <277555.c1890478030@nixpkgs.nixlore.dev>
In-Reply-To: <277555@nixpkgs.nixlore.dev>
References: <277555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277555#issuecomment-1890478030
X-GitHub-Login: dilyanpalauzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shlomif/perl-XML-LibXML/issues/81 demostrates how tests in XML::LibXML fail.  The explanation for the failing tests is a bug in libxml2-2.10, fixed at https://gitlab.gnome.org/GNOME/libxml2/-/commit/c2bbeed1fdf500d33ecf9a07213ab6088d255357 .  After applying that patch and rerunning the tests for XML::LibXML, they complete.

What problem does then the current PR solve?
