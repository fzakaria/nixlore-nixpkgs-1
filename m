From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: fix hint allowNonSourcePredicate for python packages
Date: Tue, 02 Jan 2024 20:44:49 +0000
Message-ID: <273449.c1874527165@nixpkgs.nixlore.dev>
In-Reply-To: <273449@nixpkgs.nixlore.dev>
References: <273449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273449#issuecomment-1874527165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but we basically need to match what is written here https://github.com/NixOS/nixpkgs/pull/273449/files#diff-8d6de52a69f8de7972d373a09d7a0747f88017b71242cd7bc241d61dd431101dR39 and changing that line is a breaking change.
