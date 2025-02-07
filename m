From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Fri, 07 Feb 2025 18:13:28 +0000
Message-ID: <372723.c2643667260@nixpkgs.nixlore.dev>
In-Reply-To: <372723@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#issuecomment-2643667260
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is fixed, had to disable Kompute/Vulkan support. It didn't work either way as-per: https://github.com/NixOS/nixpkgs/issues/298997
