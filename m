From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Tue, 25 Jun 2024 14:49:55 +0000
Message-ID: <322000.c2189171541@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2189171541
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not convinced the [PR that introduced this option](https://github.com/NixOS/nixpkgs/pull/93764) was desirable in the first place. If a service needs certain environment variable, it should be passed to it explicitly.

I wanted to introduce this option as a workaround of https://github.com/NixOS/nixpkgs/issues/189851. 

Importing PATH to systemd, usually fixes it.
