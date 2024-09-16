From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disko: add missing nixos-install for disko-install
Date: Mon, 16 Sep 2024 09:26:39 +0000
Message-ID: <336300.c2352414806@nixpkgs.nixlore.dev>
In-Reply-To: <336300@nixpkgs.nixlore.dev>
References: <336300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336300#issuecomment-2352414806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand why this was added but now we have another package which very often shows up in the package rebuild list whenever modules change. Not that great. eg #341838
