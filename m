From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: disable wxSupport by default
Date: Thu, 21 Nov 2024 15:18:17 +0000
Message-ID: <357895.c2491513630@nixpkgs.nixlore.dev>
In-Reply-To: <357895@nixpkgs.nixlore.dev>
References: <357895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357895#issuecomment-2491513630
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you maybe place the formatting into a separated commit? It's currently almost impossible to see what you changed.

Other than that removing wx from the default erlang derivation makes it unable to start observer. Do to this we should mention it in the release notes.
