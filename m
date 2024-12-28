From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: fix dbus service location
Date: Sat, 28 Dec 2024 19:31:23 +0000
Message-ID: <368873.c2564413681@nixpkgs.nixlore.dev>
In-Reply-To: <368873@nixpkgs.nixlore.dev>
References: <368873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368873#issuecomment-2564413681
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this a no-op? Isn't the build system using the value provided by pkg-config? If this solves the issue, did you try to upstream the patch?
