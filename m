From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Fri, 28 Feb 2025 15:29:03 +0000
Message-ID: <383904.c2690943090@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2690943090
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objections from me.

I think it might be helpful to add a notice in some prominent location, for example [here](https://nixos.wiki/wiki/Docker#Docker_Containers_as_systemd_Services), briefly explaining the need to restart certain services manually.

Even better would be to have `nixos-rebuild switch` take care of all required services automatically.
