From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Tue, 22 Apr 2025 19:51:20 +0000
Message-ID: <332296.c2822330531@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2822330531
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello everyone, 

I used this PR on my nixos install (x86_64)
- otbr-agent does start and seems to be working
  - a wpan0 interface is created 
  - oc-ctl commands return what looks like valid thread network results 
- otbr-web does start 
  - I was able to form a network through the web ui
  - the status page indicates a thread network is joined
  - topology tab in otbr-web doesn't display anything
- home assistant integration (was it in the scope of the PR ?)
  - home assistant sees the existing thread network  
  - the openthread border router integration is not autoconfigured (maybe this is expected and beyond the scope of this PR) 
  - manually adding the openthread border router integration I can add the thread network as preferred network

I have not managed to add a new device to the network but I think this is beyond the scope of the PR.
