From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yaziPlugins.smart-enter and yaziPlugins.smart-paste: collision when attempting to install together
Date: Tue, 03 Jun 2025 03:47:14 +0000
Message-ID: <411347.c2933307463@nixpkgs.nixlore.dev>
In-Reply-To: <411347@nixpkgs.nixlore.dev>
References: <411347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411347#issuecomment-2933307463
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module specific options should always be preferred over generic package lists, it's redundant to mention that.
