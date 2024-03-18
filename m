From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: uncurse arguments
Date: Mon, 18 Mar 2024 08:03:47 +0000
Message-ID: <296448.c2003146584@nixpkgs.nixlore.dev>
In-Reply-To: <296448@nixpkgs.nixlore.dev>
References: <296448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296448#issuecomment-2003146584
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks overriding `structuredExtraConfig` etc. of kernel derivation.
