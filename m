From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: 12 -> 13 if stdenv.isDarwin
Date: Wed, 27 Mar 2024 10:11:43 +0000
Message-ID: <284165.c2022384485@nixpkgs.nixlore.dev>
In-Reply-To: <284165@nixpkgs.nixlore.dev>
References: <284165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284165#issuecomment-2022384485
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.moto` is a common flaky build with lots depending on it.  Overall, flakiness is an unpleasant thing and happens for pythonPackages tests a lot.  I made sure to clear up those failures.  So now it's mainly a question whether to add x86_64-darwin before merging or not.
