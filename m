From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swraid: enable it by default
Date: Mon, 14 Oct 2024 11:30:22 +0000
Message-ID: <348134.c2410939924@nixpkgs.nixlore.dev>
In-Reply-To: <348134@nixpkgs.nixlore.dev>
References: <348134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348134#issuecomment-2410939924
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The swraid module was pretty broken last time I checked. It shipped with a bunch of systemd services that try to call things in /usr and /opt etc. Has this since been fixed?
