From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 10 Mar 2025 21:32:33 +0000
Message-ID: <287923.c2711894842@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2711894842
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could swear i added that atlernative webui method to the PR description but ig not.
I'm not sure about adding it to the example in the module itself though since its not really typical usage.
do wish there was a more appropreate way to add in little tidbits like that to module options.. but afaict there isnt so prob best to add it anyway with a comment or something

as for the download directory access, personally id say to either 
1. change it from the default to something that makes sense for your use case
2. create a media group and add urself and qbittorrent to it

no real "proper" recommendation to be made there on our part unless qbittorrent itself has some recommendation.
