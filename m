From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: add firefoxRuntime parameter
Date: Sun, 06 Jul 2025 22:49:04 +0000
Message-ID: <423036.c3042935144@nixpkgs.nixlore.dev>
In-Reply-To: <423036@nixpkgs.nixlore.dev>
References: <423036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423036#issuecomment-3042935144
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it with `firefoxpwa.override { runtime = librewolf-unwrapped; }` and without override.

Show screenshots
![PWA Window](https://github.com/user-attachments/assets/6097f70d-2074-4bd5-ac90-37a380e07303)
![About LibreWolf Window](https://github.com/user-attachments/assets/daa7802a-d185-41a1-a54c-3e71536c71c1)
