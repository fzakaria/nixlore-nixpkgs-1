From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: Build desktop proxy
Date: Mon, 01 Sep 2025 19:30:44 +0000
Message-ID: <425477.c3243145468@nixpkgs.nixlore.dev>
In-Reply-To: <425477@nixpkgs.nixlore.dev>
References: <425477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425477#issuecomment-3243145468
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~> /nix/store/ff59lis9h6m4p9516frzx42in2a61ss5-bitwarden-desktop-2025.8.1/libexec/desktop_proxy
19:30:08 [INFO] Starting Bitwarden IPC Proxy.
19:30:08 [INFO] Process args: []
19:30:08 [INFO] Attempting to connect to /home/nyan/.cache/com.bitwarden.desktop/app.bitwarden
19:30:08 [ERROR] IPC client connection error: No such file or directory (os error 2)
```

Getting this for some reason (I tried running the desktop proxy manually after seeing it didn't work and got this error)


EDIT: Ignore that, got that fixed but for some reason the app doesn't get the prompt to enable fingerprinting even though I enabled the integration on both sides?
