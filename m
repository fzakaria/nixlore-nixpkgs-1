From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 16:12:13 +0000
Message-ID: <377616.c2622082215@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2622082215
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in that case, the issue is not Omnipath-specific at all, isn't it

As far as I can see this is not connected to Omnipath at all. I can reproduce the error on my NixOS-24.11 cluster, that just has 10G ethernet. 
I did not notice that problem, since we hardly use multi-node jobs anymore.
