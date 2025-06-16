From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-rime: ensure 'default.yaml' exists to prevent startup issues
Date: Mon, 16 Jun 2025 12:03:10 +0000
Message-ID: <416105.c2976327432@nixpkgs.nixlore.dev>
In-Reply-To: <416105@nixpkgs.nixlore.dev>
References: <416105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416105#issuecomment-2976327432
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it fail with an empty default.yaml?

No, it won’t. An empty file is also a valid YAML. As long as there’s at least one default.yaml, Rime will work.
