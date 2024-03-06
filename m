From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: add missing desktop item
Date: Wed, 06 Mar 2024 00:27:02 +0000
Message-ID: <293620.r1918413023@nixpkgs.nixlore.dev>
In-Reply-To: <293620@nixpkgs.nixlore.dev>
References: <293620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293620#pullrequestreview-1918413023
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for the contribution! FYI `copyDesktopItems` needs to be added to `nativeBuildInputs` for the desktop file to get installed
