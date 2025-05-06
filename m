From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Pipewire modules in context.modules are not found
Date: Tue, 06 May 2025 10:33:58 +0000
Message-ID: <404511.c2854073734@nixpkgs.nixlore.dev>
In-Reply-To: <404511@nixpkgs.nixlore.dev>
References: <404511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404511#issuecomment-2854073734
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not going to work. As the documentation says:

> This does not affect the PipeWire daemon by any means. It exists simply to allow loading libpipewire modules inside WirePlumber. This is usually useful to load PipeWire protocol extensions, so that you can export custom objects to PipeWire and other clients.
