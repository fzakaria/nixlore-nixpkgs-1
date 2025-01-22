From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3: 3.1.8 -> 3.2.0
Date: Wed, 22 Jan 2025 18:58:48 +0000
Message-ID: <375829.r2568038897@nixpkgs.nixlore.dev>
In-Reply-To: <375829@nixpkgs.nixlore.dev>
References: <375829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375829#pullrequestreview-2568038897
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the bump!

If you have the time, could you also add `vulkan-headers` and `vulkan-loader` to `dlopenPropagatedInputs` (as suggested [here](https://github.com/NixOS/nixpkgs/issues/324694#issuecomment-2599866321))? It should be supported on (basically) all systems. If not, I can always make a follow up :)

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
