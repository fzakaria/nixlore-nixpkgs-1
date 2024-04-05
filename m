From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xonsh: set dontWrapPythonPrograms"
Date: Fri, 05 Apr 2024 09:25:26 +0000
Message-ID: <301449.r1982455921@nixpkgs.nixlore.dev>
In-Reply-To: <301449@nixpkgs.nixlore.dev>
References: <301449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301449#pullrequestreview-1982455921
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fix is needed. Seeing as you were the one removing the wrapping, i see no issue with you putting it back. But eventually xonsh-unwrapped should be available by itself and maybe less hacky too...

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
