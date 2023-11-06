From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser is broken on some systems if vulkan support is enabled
Date: Mon, 06 Nov 2023 02:14:36 +0000
Message-ID: <264668.c1793974989@nixpkgs.nixlore.dev>
In-Reply-To: <264668@nixpkgs.nixlore.dev>
References: <264668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264668#issuecomment-1793974989
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say `enableVulkan` should default to `false`? Otherwise lots of people will have broken setups (as I did).

I wouldn't say mine is broken exactly, but it definitely has problems for me on i915 on Sway when Vulkan is enabled (copy/pasting freezes both qutebrowser and the app I was pasting to, right click takes a long time to register, I couldn't scroll some web pages with mouse any longer, etc)

If enough other people are encountering issues, it should maybe default to false for now, but I may just be an outlier here, idk
