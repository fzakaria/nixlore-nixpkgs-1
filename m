From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slumber: init at 1.0.1
Date: Thu, 02 May 2024 07:54:28 +0000
Message-ID: <308200.c2089836770@nixpkgs.nixlore.dev>
In-Reply-To: <308200@nixpkgs.nixlore.dev>
References: <308200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308200#issuecomment-2089836770
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for providing feedback! @Aleksanaa I would like to also have it working for Darwin based systems.

As I'm quite new to nix I didn't know about `nixpkgs-review`, I will look into that to reproduce the test failures locally. Just having some issues with my internet as I am traveling.

In the meanwhile I have prepared a fix locally, following @JayRovacsek's proposal and would need to narrow down the `buildInputs`. @JayRovacsek  is there a way to test the Darwin build without owning any Apple hardware?
