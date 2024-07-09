From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Tue, 09 Jul 2024 16:50:34 +0000
Message-ID: <324672.c2218220767@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2218220767
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup looks like something changed upstream and (likely unrelated to this PR), cupy still can't build, but now for a different reason.
