From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 07:50:31 +0000
Message-ID: <274052.c2241515009@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-2241515009
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s Keep in mind that setting the defaults to `null` is intentional here, as the user's config is merged into upstream defaults at runtime
