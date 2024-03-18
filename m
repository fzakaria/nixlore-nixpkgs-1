From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Mon, 18 Mar 2024 01:00:48 +0000
Message-ID: <293296.c2002699469@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002699469
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and it flickers to death for me

this makes me think you're still on xwayland, as that's a pretty well known issue there. could you confirm with the kwin debug console -- just as a sanity check?

> Quick question, what specific NixOS unstable commit you're using specifically?

d691274a972b3165335d261cc4671335f5c67de9 on nixos-unstable
