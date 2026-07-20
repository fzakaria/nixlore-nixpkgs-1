From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: passt not in service path
Date: Mon, 20 Jul 2026 13:32:34 +0000
Message-ID: <400643.c5022826871@nixpkgs.nixlore.dev>
In-Reply-To: <400643@nixpkgs.nixlore.dev>
References: <400643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400643#issuecomment-5022826871
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not fully solved, `libvirt-python` is unable to find `passt` when executed within `virt-manager`. Would it make sense to inject the path into the Python package or `virt-manager` itself?
