From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable update scripts for several packages
Date: Fri, 07 Mar 2025 02:41:37 +0000
Message-ID: <383830.c2705389452@nixpkgs.nixlore.dev>
In-Reply-To: <383830@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830#issuecomment-2705389452
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I ask what the motivation is to add nix-update to these packages? nix-update will also work without this attribute - it's mainly useful to hardcode custom flags for nix-update.
