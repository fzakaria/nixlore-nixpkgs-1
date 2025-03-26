From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.6.4 -> 2.7.0
Date: Wed, 26 Mar 2025 06:44:32 +0000
Message-ID: <390052.c2753390327@nixpkgs.nixlore.dev>
In-Reply-To: <390052@nixpkgs.nixlore.dev>
References: <390052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390052#issuecomment-2753390327
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but it's not easy to rebuild all the way to `perlPackages.XMLParser`.  (CI timed out)  Even so it's good to have it in `.passthru.tests`.
