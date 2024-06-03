From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: add optional support for pipewire driver
Date: Mon, 03 Jun 2024 16:43:44 +0000
Message-ID: <316940.c2145676603@nixpkgs.nixlore.dev>
In-Reply-To: <316940@nixpkgs.nixlore.dev>
References: <316940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316940#issuecomment-2145676603
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to set `withPipewire` based on the `services.pipewire.enable` setting on NixOS?
