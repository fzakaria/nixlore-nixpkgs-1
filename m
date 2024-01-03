From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 03 Jan 2024 04:26:48 +0000
Message-ID: <264621.c1874833622@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1874833622
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CobaltCause I'd rather rebase after your PR makes it to staging. I don't feel like going through the headache of switching target branches or making more PRs at this time.

I did just check out your libvpl package definition. It's surprising that you don't need the laundry list of X and Wayland buildInputs that I needed to wrestle in! I'd probably go with your definition at this time since it seems like upstream is changing things quickly and I looked at this over a month ago now.
