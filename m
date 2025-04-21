From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: use c++ 17 to fix protobuf support
Date: Mon, 21 Apr 2025 10:52:40 +0000
Message-ID: <386339.c2818166696@nixpkgs.nixlore.dev>
In-Reply-To: <386339@nixpkgs.nixlore.dev>
References: <386339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386339#issuecomment-2818166696
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an alternative I would take a look at #375774

That other PR _downgrades_ protobuf as used by opencv in the second commit (623bb414eed06f91e85792189c800453f8c34557), is that the best solution here?
