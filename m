From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-23.05] electron_{22,24}-bin: Mark EOL"
Date: Wed, 25 Oct 2023 05:39:03 +0000
Message-ID: <263231.c1778548733@nixpkgs.nixlore.dev>
In-Reply-To: <263231@nixpkgs.nixlore.dev>
References: <263231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263231#issuecomment-1778548733
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got confused, but they probably meant that *NixOS 23.05* is EOL in about two months.

Our usual workflow for a stable NixOS release is to remove/EOL before that NixOS release happens if upstream EOL is expected to happen during its duration, but we don't always manage to do that.
