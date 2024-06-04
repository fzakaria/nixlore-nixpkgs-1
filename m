From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 04 Jun 2024 09:35:41 +0000
Message-ID: <270372.c2147067311@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2147067311
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're building from source, you should also set `INSTALLATION_METHOD_PACKAGE_MANAGER`. We have an integrated updater that will notify the user about a new version. If you set this compile constant, we will tell the user to update using their package manager.
