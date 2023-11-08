From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser is broken on some systems if vulkan support is enabled
Date: Wed, 08 Nov 2023 11:01:45 +0000
Message-ID: <264668.c1801651306@nixpkgs.nixlore.dev>
In-Reply-To: <264668@nixpkgs.nixlore.dev>
References: <264668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264668#issuecomment-1801651306
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I may just be an outlier here, idk

I have all of the problems you mention. Setting `enableVulkan=false` seems to fix them.

I'm also using sway and i915 on an i5-10210U.
