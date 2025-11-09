From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astromenace: 1.4.2 -> 1.4.3
Date: Sun, 09 Nov 2025 22:28:09 +0000
Message-ID: <383577.c3508895349@nixpkgs.nixlore.dev>
In-Reply-To: <383577@nixpkgs.nixlore.dev>
References: <383577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383577#issuecomment-3508895349
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz Done. :checkered_flag: 

The project can now build the application with `cmake ... -DINSTALL_DESKTOP_ENTRY=ON` to put the Desktop Entry and related icons in place. The target paths can be overridden if needed.

Does that help for making the installation with desktop entry easily possible? I'd be interested to see how.
