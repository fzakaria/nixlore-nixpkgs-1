From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Thu, 21 Mar 2024 11:05:52 +0000
Message-ID: <296866.c2011954699@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2011954699
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the package from the individual desktop managers have higher priority instead? For instance, the qt version should be preferred on plasma, no? With this change, the user would need to be aware to override it themselves if using x11?
