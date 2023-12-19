From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve NixOS error messages for systemd.services config
Date: Tue, 19 Dec 2023 05:28:54 +0000
Message-ID: <275296.c1862145615@nixpkgs.nixlore.dev>
In-Reply-To: <275296@nixpkgs.nixlore.dev>
References: <275296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275296#issuecomment-1862145615
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Restart` value `on-error` is invalid, see `man systemd.service` for valid values.
