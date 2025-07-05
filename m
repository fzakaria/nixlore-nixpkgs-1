From: "danielgafni" <danielgafni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacedrive: Cannot pass setup screen
Date: Sat, 05 Jul 2025 21:53:33 +0000
Message-ID: <411693.c3040313781@nixpkgs.nixlore.dev>
In-Reply-To: <411693@nixpkgs.nixlore.dev>
References: <411693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411693#issuecomment-3040313781
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't even start Spacedrive `0.4.3` for the first time!

```

  2025-07-05T21:51:44.007932Z ERROR sd_core::api::keys: Failed to read file: "No such file or directory (os error 2)"
    at core/src/api/keys.rs:66

  2025-07-05T21:51:44.007957Z ERROR rspc::internal::jsonrpc_exec: Error executing query operation String("43neaoxu5fu"): ErrResolverError(Error { code: InternalServerError, message: "Failed to read file \"/home/dan/.local/share/spacedrive/.sdks\"", cause: None })
    at /home/runner/.cargo/git/checkouts/rspc-264254b19e111e45/6a77167/src/internal/jsonrpc_exec.rs:224

Gdk-Message: 00:51:44.174: Error 71 (Protocol error) dispatching to Wayland display.
```
