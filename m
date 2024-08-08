From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] openmpi & pmix: fix build & evaluation on Darwin
Date: Thu, 08 Aug 2024 09:14:32 +0000
Message-ID: <333016.c2275340582@nixpkgs.nixlore.dev>
In-Reply-To: <333016@nixpkgs.nixlore.dev>
References: <333016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333016#issuecomment-2275340582
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in that case, shouldn't we target staging ?

For changes with a rebuild count below 500 this is not required (tensorflow is just a big package to build).

@doronbehar do you also want add yourself to the maintainer list of openmpi? 2 are more than 1.
