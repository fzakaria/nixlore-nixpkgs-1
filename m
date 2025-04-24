From: "BogdanFloris" <BogdanFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Auto-resizing / auto-adjusting the guest resolution to VMware window size does not work
Date: Thu, 24 Apr 2025 06:45:19 +0000
Message-ID: <396378.c2826551075@nixpkgs.nixlore.dev>
In-Reply-To: <396378@nixpkgs.nixlore.dev>
References: <396378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396378#issuecomment-2826551075
X-GitHub-Login: BogdanFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm I have the same issue. I can also manually set it using `xrandr -o <resolution>` but I would prefer if this was done automatically.
