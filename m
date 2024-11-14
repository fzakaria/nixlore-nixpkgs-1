From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.5.57 -> 1.6.30
Date: Thu, 14 Nov 2024 21:33:16 +0000
Message-ID: <349683.c2477453206@nixpkgs.nixlore.dev>
In-Reply-To: <349683@nixpkgs.nixlore.dev>
References: <349683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349683#issuecomment-2477453206
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think part of the problem is that upstream also don’t care to support any version *newer* than their exact pins. So pinning Pandoc for the entire distro based on one binary package we ship seems unreasonable, though maybe we could get away with just shipping the latest more than we could the current policy. (Still, it doesn’t seem unlikely that it’ll turn out that another mismatching Quarto dependency version will become the next problem.)
