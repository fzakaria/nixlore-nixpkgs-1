From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix flaky scripted.dhcpSimple test
Date: Wed, 04 Dec 2024 18:45:16 +0000
Message-ID: <361834.c2518261085@nixpkgs.nixlore.dev>
In-Reply-To: <361834@nixpkgs.nixlore.dev>
References: <361834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361834#issuecomment-2518261085
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing looks good to me.  On an idle larger machine I did a few runs of both before and after this PR, getting 100% failures and 100% successes.
