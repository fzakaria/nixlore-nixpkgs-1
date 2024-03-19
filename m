From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: update to latest
Date: Tue, 19 Mar 2024 16:18:23 +0000
Message-ID: <290138.c2007609125@nixpkgs.nixlore.dev>
In-Reply-To: <290138@nixpkgs.nixlore.dev>
References: <290138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290138#issuecomment-2007609125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move any packages of interest out of nodePackages and package them with buildNpmPackage instead.
