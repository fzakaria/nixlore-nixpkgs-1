From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy: nginx extension module no longer forwards `X-User`
Date: Mon, 06 May 2024 01:48:54 +0000
Message-ID: <305266.c2095067189@nixpkgs.nixlore.dev>
In-Reply-To: <305266@nixpkgs.nixlore.dev>
References: <305266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305266#issuecomment-2095067189
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, I haven't been able to have time to test it out. Now that I do, it seems like `virtualHosts` has been converted to `attrset`. This won't be an easy find-and-replace for me to try in my setup, so I will have to find some time to do proper cleanup.
