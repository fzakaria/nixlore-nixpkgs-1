From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoreDNS externalPlugins: ordering of `plugin.cfg`
Date: Mon, 19 May 2025 15:18:44 +0000
Message-ID: <354869.c2891418441@nixpkgs.nixlore.dev>
In-Reply-To: <354869@nixpkgs.nixlore.dev>
References: <354869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354869#issuecomment-2891418441
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some looking around in GitHub and I found multiple attempts to implement this: 

- https://github.com/NixOS/nixpkgs/pull/360798 - My implementation. Can place plugins relative to other plugins (before or after) or at the start / end of the file. 
- https://github.com/NixOS/nixpkgs/pull/309763 - Can place plugins before others.
- https://github.com/NixOS/nixpkgs/pull/361821 - Can insert plugins at a specified line number
