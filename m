From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Mon, 08 Apr 2024 18:10:48 +0000
Message-ID: <300343.c2043383465@nixpkgs.nixlore.dev>
In-Reply-To: <300343@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#issuecomment-2043383465
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tcmal It looks like you omitted your earlier changes to the module test from the PR, which means that the upload base URL is no longer being set: <https://github.com/NixOS/nixpkgs/compare/eb01e4856cdf2212ef95c89a00f39ed969e5bd9b..5116d02ba03cdc8b0d033cb7b1825b5a7fb5d190#diff-9a3a1a75457221f8bb90ae13db288c63d6b452bb58e332abc52203504372f70d>
