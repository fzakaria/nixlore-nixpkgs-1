From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: use testers.testVersion instead of versionCheckHook
Date: Thu, 05 Jun 2025 05:46:18 +0000
Message-ID: <414140.c2942846336@nixpkgs.nixlore.dev>
In-Reply-To: <414140@nixpkgs.nixlore.dev>
References: <414140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414140#issuecomment-2942846336
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, i did not know `versionCheckHook`can't be used in bootstrap - is there any documentation about this limitation? And why did jq build completely fine on my machine if it supposedly breaks?
