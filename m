From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isw: init at 0.3.0
Date: Tue, 24 Sep 2024 14:48:30 +0000
Message-ID: <344207.c2371529605@nixpkgs.nixlore.dev>
In-Reply-To: <344207@nixpkgs.nixlore.dev>
References: <344207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344207#issuecomment-2371529605
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thom-cameron Packages in `by-name` are using `package.nix` rather than `default.nix`. See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#example.
