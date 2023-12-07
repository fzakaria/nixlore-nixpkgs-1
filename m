From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serverless: use buildNpmPackage
Date: Thu, 07 Dec 2023 01:53:58 +0000
Message-ID: <271034.c1844040741@nixpkgs.nixlore.dev>
In-Reply-To: <271034@nixpkgs.nixlore.dev>
References: <271034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271034#issuecomment-1844040741
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changed attribute path is not really indicated in the commit message. 

Is it possible to add an alias? [There is lots of downstream use](https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+nodePackages.serverless)
