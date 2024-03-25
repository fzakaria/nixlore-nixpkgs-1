From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2patool: init at 0.8.2
Date: Mon, 25 Mar 2024 22:26:57 +0000
Message-ID: <292020.r1958887628@nixpkgs.nixlore.dev>
In-Reply-To: <292020@nixpkgs.nixlore.dev>
References: <292020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292020#pullrequestreview-1958887628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You are not using pkgs/by-name and the package is not loaded automatically. The easiest is, if you move the files and rename default to package.nix and then try building it locally.
