From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Tue, 30 Jan 2024 02:51:53 +0000
Message-ID: <284804.c1915980343@nixpkgs.nixlore.dev>
In-Reply-To: <284804@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#issuecomment-1915980343
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't build on x86_64-darwin

Full log: https://fars.ee/sJaE

```
❯ nix build github:Aleksanaa/nixpkgs/paper-plane#paper-plane
       last 10 log lines:
       >
       > upgrade: 'bind-property' is no longer needed. Use 'bind' instead. (blueprint 0.8.2)
       > at ../src/ui/session/sidebar/chat_folder/bar.blp line 41 column 29:
       >   41 |        selected-chat-list: bind-property template.selected-chat-list bidirectional;
       >      |                            ^
       >
       > [33/34] Generating src/ui/ui-resources_gresource with a custom command
       > FAILED: src/paper-plane
       > /nix/store/dsvdw81x1nzb0c2lr5shywmwffl8dw1s-coreutils-9.4/bin/env CARGO_HOME=/private/tmp/nix-build-paper-plane-0.1.0-beta.5.drv-0/source/build/cargo-home /nix/store/idh95h6k2zp83h1v556jq9n47ak4pf2j-cargo-1.74.0/bin/cargo build --manifest-path /private/tmp/nix-build-paper-plane-0.1.0-beta.5.drv-0/source/Cargo.toml --target-dir /private/tmp/nix-build-paper-plane-0.1.0-beta.5.drv-0/source/build/src --release && cp src/release/paper-plane src/paper-plane
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/9cm8lfczbhr15nxsyiwwwg34g849w7i2-paper-plane-0.1.0-beta.5.drv'.
```
