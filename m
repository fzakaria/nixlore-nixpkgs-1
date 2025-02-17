From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: add option to listen on Unix socket
Date: Mon, 17 Feb 2025 09:07:17 +0000
Message-ID: <379919.r2620434579@nixpkgs.nixlore.dev>
In-Reply-To: <379919@nixpkgs.nixlore.dev>
References: <379919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379919#pullrequestreview-2620434579
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a modified NixOS test, and works great, thanks! Could you also add a note in the `port` option that says that it'll be ignored if `unixSocket` is used?
