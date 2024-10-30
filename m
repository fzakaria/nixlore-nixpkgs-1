From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmolcas: remove static libraries in output
Date: Wed, 30 Oct 2024 09:41:01 +0000
Message-ID: <352074.c2446348959@nixpkgs.nixlore.dev>
In-Reply-To: <352074@nixpkgs.nixlore.dev>
References: <352074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352074#issuecomment-2446348959
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split output does not work for some reason in the current setting. For the shared library situation this provides no advantage anyway. The static library case is a non-standard special case.

@sheepforce Should be good then as is now?
