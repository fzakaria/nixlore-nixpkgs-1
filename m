From: "Hyffer" <Hyffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Mon, 09 Feb 2026 09:26:22 +0000
Message-ID: <417641.c3870451281@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-3870451281
X-GitHub-Login: Hyffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just tried using a package overlay with iptables-1.8.10 from 24.11 and it did solve my issues. Perhaps your issues have a different root cause.

Same issue here. Some ip6tables FORWARD rules are missing for custom bridge network. I tried with iptables-1.8.10 but with no luck, still the same problem. (Docker version 28.5.2)
