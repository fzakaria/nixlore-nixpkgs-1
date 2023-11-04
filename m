From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.anywidget: 0.7.0 -> 0.7.1
Date: Sat, 04 Nov 2023 05:16:56 +0000
Message-ID: <265378.c1793344474@nixpkgs.nixlore.dev>
In-Reply-To: <265378@nixpkgs.nixlore.dev>
References: <265378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265378#issuecomment-1793344474
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265378` at 5065a42e run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.gradio
- python310Packages.gradio-client <https://gist.github.com/natsukium/4761d029bcdca5cbab0a044147fb678a>
- python311Packages.gradio
- python311Packages.gradio-client <https://gist.github.com/natsukium/9850f5b5c2136e4d9796bbaa764d1166>

  8 packages built successfully:

- python310Packages.altair
- python310Packages.anywidget
- python310Packages.streamlit
- python310Packages.vega
- python311Packages.altair
- python311Packages.anywidget
- streamlit (python311Packages.streamlit)
- python311Packages.vega

This failure seems to be related to `sandbox = true`.
