From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: phpExtensions.php-systemd
Date: Sat, 14 Jun 2025 17:08:53 +0000
Message-ID: <262142.c2972877581@nixpkgs.nixlore.dev>
In-Reply-To: <262142@nixpkgs.nixlore.dev>
References: <262142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262142#issuecomment-2972877581
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just packaged "php-systemd" in #416733 and successfully tested it with my nextcloud instance.

Instead of removing the "systemd" variant from the "log_type" option, we could add the extension if set: #416735.
