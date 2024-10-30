From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 02:26:39 +0000
Message-ID: <349198.c2445691061@nixpkgs.nixlore.dev>
In-Reply-To: <349198@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#issuecomment-2445691061
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Written a rudimentary NixOS module that, for the most part, covers everything that I could see documented in the `man `pages and on the GitHub repo itself.

There are a lot of things that aren't explicitly documented, and a lot of technical jargon that I presume pertains uniquely to an Intel CPU. Documenting this was outside of my scope and arguably I do not believe it should be documented here anyways, but rather something that the user must figure out themselves.

I will write a NixOS test for this module as well. That's to come later.

cc @Anifyuli for testing of the module, including some of the more elusive options. An exhaustive test of everything would be the most preferrable, but a minimal test is still fine.
