From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasthenry: fix build with gcc 14
Date: Wed, 21 May 2025 23:13:30 +0000
Message-ID: <409573.c2899475982@nixpkgs.nixlore.dev>
In-Reply-To: <409573@nixpkgs.nixlore.dev>
References: <409573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409573#issuecomment-2899475982
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved `$out/share/{doc,examples}/${pname}-${version}` -> `$out/share/{doc,examples}` to have a FOD
