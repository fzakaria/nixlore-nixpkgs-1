From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.gradio-client: 0.14.0 -> 0.16.1, python311Packages.gradio: 4.27.0 -> 4.29.0
Date: Sat, 11 May 2024 10:11:37 +0000
Message-ID: <310295.c2105663221@nixpkgs.nixlore.dev>
In-Reply-To: <310295@nixpkgs.nixlore.dev>
References: <310295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310295#issuecomment-2105663221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They fail in `diffusers` right? The fix is in a commit i've yet to hunt down. The problem lies in pytorch according to the diffusers maintainers.

I skipped the dymano test on python 3.12.
It should now build fine. I am running `nixpkgs-review`.
