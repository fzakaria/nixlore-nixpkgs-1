From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Thu, 26 Jun 2025 07:19:52 +0000
Message-ID: <418547.c3007449251@nixpkgs.nixlore.dev>
In-Reply-To: <418547@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#issuecomment-3007449251
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is very strange. You may want to disable tests on darwin since the library seems to build fine otherwise.
