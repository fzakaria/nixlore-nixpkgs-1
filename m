From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.6.43 -> 1.7.29
Date: Thu, 01 May 2025 17:46:34 +0000
Message-ID: <403350.c2845348877@nixpkgs.nixlore.dev>
In-Reply-To: <403350@nixpkgs.nixlore.dev>
References: <403350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403350#issuecomment-2845348877
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for opening this PR. I think we need to make an effort to be sure the patch is no longer needed since there's been compatibility issues with quarto and deno 2 in the past (See the comments before [#349683 (comment)](https://github.com/NixOS/nixpkgs/pull/349683#issuecomment-2466014739) and the referenced PR where this patch was introduced).
> 
> Much of the patch is no longer needed (e.g. `Deno.copy` needed to be patched before, but is fixed in this version), but there's are a few lines that seem to still apply.
> 
> Here is my current read on what we can still carry over (GitHub isn't allowing me to upload a `.patch` file for some reason): [deno2.txt](https://github.com/user-attachments/files/20002492/deno2.txt) This patch is compatible with the newer version so you shouldn't have trouble building quarto, but let's try to test if `quarto render` still works as expected.
> 
> Word documents render just fine AFAICT. I'll try to test PDF and HTML a little later.

Thanks! I have added your version of the patch back.
