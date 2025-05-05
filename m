From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gst-devtools
Date: Mon, 05 May 2025 13:07:37 +0000
Message-ID: <404300.c2850953343@nixpkgs.nixlore.dev>
In-Reply-To: <404300@nixpkgs.nixlore.dev>
References: <404300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404300#issuecomment-2850953343
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `dots-viewer` is all that differs, a possibly bad idea is to drop it with `(lib.mesonEnable "dots_viewer" false)`, which would also make the build Rust-free...
