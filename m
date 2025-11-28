From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Fri, 28 Nov 2025 23:21:47 +0000
Message-ID: <415884.c3590686841@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3590686841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The significance of the NixOS module is allowing for bazaar to be run as a background service, integrate with both krunner and gnome shell search providers and also provide a non-package override interface to adding blocklists and content themes. 

Nixpkgs doesn't have to set these values, so they're blank by default, but they should be exposed.
