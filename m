From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws updates
Date: Wed, 01 May 2024 17:59:20 +0000
Message-ID: <308140.c2088848788@nixpkgs.nixlore.dev>
In-Reply-To: <308140@nixpkgs.nixlore.dev>
References: <308140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308140#issuecomment-2088848788
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `aws-sdk-cpp.passthru.tests`

darwin arrow build fails because of a failed dependency hypothesis
`FileNotFoundError: [Errno 2] No such file or directory: '/build/source/hypothesis-python/.hypothesis/unicode_data/14.0.0/charmap.json.gz'`
