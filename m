From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: allow importing module without activation
Date: Thu, 16 Nov 2023 14:50:50 +0000
Message-ID: <267764.c1814607974@nixpkgs.nixlore.dev>
In-Reply-To: <267764@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764#issuecomment-1814607974
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illustris  that is what I first tried, but that only leads to infinite recursion.    
I had found a few possible routes I tried before going down this route (https://www.google.com/search?q=nixos+conditionally+import)  
Am I correct in understanding that the imports are imported before the options are evaluated?

(oh and the sample above leads to infinite recursion)
