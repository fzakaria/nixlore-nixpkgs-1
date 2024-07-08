From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.f3d: 2.4.0 -> 2.5.0
Date: Mon, 08 Jul 2024 17:31:22 +0000
Message-ID: <324022.c2214784792@nixpkgs.nixlore.dev>
In-Reply-To: <324022@nixpkgs.nixlore.dev>
References: <324022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324022#issuecomment-2214784792
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The headless build is as i understand it a temporary upstream workaround to a segfault in vtk when DISPLAY is unset, meaning we may need to remove the headless variants in the future. If that sounds ok to you then by all means go ahead. :+1:
