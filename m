From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: unconditionally disable format hardening
Date: Fri, 27 Jun 2025 12:42:38 +0000
Message-ID: <418934.c3012949967@nixpkgs.nixlore.dev>
In-Reply-To: <418934@nixpkgs.nixlore.dev>
References: <418934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418934#issuecomment-3012949967
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, given that checking what compiler we're using causes infinite recursion (at least until #365057), I think unconditionally disabling format hardening is actually the best we can do :(
