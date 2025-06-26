From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Thu, 26 Jun 2025 02:31:49 +0000
Message-ID: <419838.c3006836166@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3006836166
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having Firefox crash intermittently and I reckon is because of libva and this faulty firmware release hiccup that's been going on, unfortunately it is refusing to save crash dumps so I haven't been able to report this further.  

EDIT: still crashing in `cbbce56`. I could tell even before the crash since I lost video output on early boot, since I load amdgpu early so it picks that up instead of my other GPU.
