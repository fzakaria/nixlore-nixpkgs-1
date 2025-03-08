From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb.adapter: fix LLDB_DEBUGSERVER_PATH for darwin
Date: Sat, 08 Mar 2025 12:53:25 +0000
Message-ID: <388192.rc1986072253@nixpkgs.nixlore.dev>
In-Reply-To: <388192.rc1986070932@nixpkgs.nixlore.dev>
References: <388192@nixpkgs.nixlore.dev> <388192.rc1986070932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388192#discussion_r1986072253
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -9,6 +9,15 @@
>    src,
>    version,
>  }:
> +let
> +  # Same as in ./default.nix line 69

I moved it to the adapter.nix and then reuse in default (because it actually installs adapter, so using adapter's vars is fine)
