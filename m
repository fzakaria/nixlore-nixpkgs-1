From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Failed to load steamui.so
Date: Mon, 24 Feb 2025 11:57:13 +0000
Message-ID: <384622.c2678203078@nixpkgs.nixlore.dev>
In-Reply-To: <384622@nixpkgs.nixlore.dev>
References: <384622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384622#issuecomment-2678203078
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - host os: **Linux 6.13.3-cachyos,** NixOS, 25.05 (Warbler), 25.05.20250221.32fb99b

Neglected to mention that I also used the cachyos kernel. Was about to try out a different one to see if that was the culprit when the 6.13.4 updated rolled out. That fixed it.
