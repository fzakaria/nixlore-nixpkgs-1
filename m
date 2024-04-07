From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: enable wayland via ozone
Date: Sun, 07 Apr 2024 09:42:13 +0000
Message-ID: <300946.c2041394084@nixpkgs.nixlore.dev>
In-Reply-To: <300946@nixpkgs.nixlore.dev>
References: <300946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300946#issuecomment-2041394084
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it out now, and it seems to fix morgen in wayland. Already had a similiar override locally. The same fix was used for [Discord](https://github.com/NixOS/nixpkgs/blob/c568239bcc990050b7aedadb7387832440ad8fb1/pkgs/applications/networking/instant-messengers/discord/linux.nix#L102), so lgtm. I agree with @Aleksanaa, though. I will approve it after you renamed the commit and PR.
