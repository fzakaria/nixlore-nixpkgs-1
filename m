From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Wed, 25 Sep 2024 20:26:54 +0000
Message-ID: <292641.c2375187915@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2375187915
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried packaging ente-desktop. Got it building fine, but seems to always want to be in dev mode and embed from localhost:3000. Oddly, the same thing happens if I extract the upstream AppImage and run the asar from that directly with Nixpkgs’ `electron`. Something is amiss and not sure what yet.
