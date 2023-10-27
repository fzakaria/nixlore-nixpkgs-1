From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: 21.1.8 -> 21.1.9
Date: Fri, 27 Oct 2023 06:22:52 +0000
Message-ID: <263689.c1782363937@nixpkgs.nixlore.dev>
In-Reply-To: <263689@nixpkgs.nixlore.dev>
References: <263689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263689#issuecomment-1782363937
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big contributor to rebuild count is actually luit (-> xterm), not xorg-server. Can we separate these and send the luit update to staging?
