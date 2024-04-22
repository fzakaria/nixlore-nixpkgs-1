From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 packages do not handle webp or avif image formats
Date: Mon, 22 Apr 2024 07:34:19 +0000
Message-ID: <304523.c2068687882@nixpkgs.nixlore.dev>
In-Reply-To: <304523@nixpkgs.nixlore.dev>
References: <304523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304523#issuecomment-2068687882
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to install qtimageformats globally, I'm not sure adding it to every single place where it could potentially be used is worth it.
