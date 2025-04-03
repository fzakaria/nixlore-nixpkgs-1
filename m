From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Thu, 03 Apr 2025 19:32:51 +0000
Message-ID: <395817.c2776742539@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2776742539
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So why do we not want to wrap cosmic-comp with Xwayland, requiring Xwayland to be globally, but we do want to wrap COSMIC apps with the icon paths rather than requiring them to be globally installed?  Shouldn't we at least be consistent?
