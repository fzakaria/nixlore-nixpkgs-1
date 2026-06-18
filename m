From: "alexandre-abrioux" <alexandre-abrioux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Thu, 18 Jun 2026 08:16:35 +0000
Message-ID: <417641.c4739590086@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-4739590086
X-GitHub-Login: alexandre-abrioux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chreekat I tried removing `networking.firewall.trustedInterfaces = [ "br+" ]` from my config after upgrading to 26.05, and I'm back with Docker containers not being able to access host services. I'm not sure, though, whether it relates to the original described issue: "unable to expose Docker containers to the host's local network".
