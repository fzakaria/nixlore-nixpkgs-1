From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.50.1 -> 1.52.0
Date: Tue, 31 Oct 2023 08:45:40 +0000
Message-ID: <264449.c1786759718@nixpkgs.nixlore.dev>
In-Reply-To: <264449@nixpkgs.nixlore.dev>
References: <264449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264449#issuecomment-1786759718
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trayscale just takes forever to build, because it's a cgo GTK4 app, and it's building one C file at a time.

@ofborg build trayscale
