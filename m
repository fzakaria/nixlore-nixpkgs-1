From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 18:06:33 +0000
Message-ID: <408421.r2885893918@nixpkgs.nixlore.dev>
In-Reply-To: <408421@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#pullrequestreview-2885893918
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should separate your addition to the maintainers, the package and module creation, use commit messages like:
`maintainers: add naggie`
`dsnet: init at 0.8.1`
`dsnet: init module`
But if you wish to use one commit for the package and the module still just use something like this: `dsnet: init at 0.8.1 and init module`
