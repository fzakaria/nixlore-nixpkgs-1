From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HUGE output size of `python311Packages.jupyter-server` on Darwin
Date: Wed, 27 Mar 2024 12:04:11 +0000
Message-ID: <299427.c2022605050@nixpkgs.nixlore.dev>
In-Reply-To: <299427@nixpkgs.nixlore.dev>
References: <299427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299427#issuecomment-2022605050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling `doStrip` reduces the size to normal values.
