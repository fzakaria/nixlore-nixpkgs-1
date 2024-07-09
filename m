From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Tue, 09 Jul 2024 12:53:27 +0000
Message-ID: <325545.c2217652127@nixpkgs.nixlore.dev>
In-Reply-To: <325545@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#issuecomment-2217652127
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed code for manually patching `pyproject.toml` since `setuptools=^70.0.0` and `psutil=^6.0.0` are now available in nixpkgs.
