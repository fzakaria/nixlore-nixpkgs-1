From: "marnym" <marnym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix for overrides not in a registry
Date: Wed, 03 Jul 2024 02:21:03 +0000
Message-ID: <324004.c2204919523@nixpkgs.nixlore.dev>
In-Reply-To: <324004@nixpkgs.nixlore.dev>
References: <324004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324004#issuecomment-2204919523
X-GitHub-Login: marnym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A question/suggestion on the test case. Would it be better to use some other package as the test case, such as creating a simple `HelloWorld` package? 
If the author of `CellFishing.jl` decides to remove the repository it would make the test fail.
