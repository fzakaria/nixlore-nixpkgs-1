From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FurMark
Date: Fri, 30 May 2025 07:12:13 +0000
Message-ID: <301760.c2921439071@nixpkgs.nixlore.dev>
In-Reply-To: <301760@nixpkgs.nixlore.dev>
References: <301760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301760#issuecomment-2921439071
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor it's gui trying to write logs in /nix/store, afaik gui doesn't take any arguments, so on newer versions you can only use the cli
