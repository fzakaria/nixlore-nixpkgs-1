From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis: add sequential upgrade path through 8.1
Date: Tue, 04 Aug 2026 16:07:44 +0000
Message-ID: <409138.r4856565576@nixpkgs.nixlore.dev>
In-Reply-To: <409138@nixpkgs.nixlore.dev>
References: <409138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409138#pullrequestreview-4856565576
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me like the different derivativions share most of their code. Can we make them call a generic builder instead to deduplicate that?
