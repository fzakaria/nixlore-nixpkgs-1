From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Thu, 13 Feb 2025 15:07:30 +0000
Message-ID: <380842.c2656896777@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#issuecomment-2656896777
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/crystal-lang/crystal/commit/c2be6220b1745a5948e8fff90ab96a30a1902c56 Crystal 1.2 doesn't have the interpreter, so ideally we merge https://github.com/NixOS/nixpkgs/pull/381772 first to avoid more conditionals
