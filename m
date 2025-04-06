From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Sun, 06 Apr 2025 12:00:58 +0000
Message-ID: <370473.c2781387194@nixpkgs.nixlore.dev>
In-Reply-To: <370473@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#issuecomment-2781387194
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @wrvsrx! I was able to test it just now and the service does all things expected from Baikal: CalDAV, CardDAV and Admin Interface all work as expected. 

Your module does not allow to configure Baikal declaratively. It would be nice to have an option to do so. Then config file should obviously be read-only (as per nixos' design), which might cause issues with Baikal

> After uploading, you must make sure that the Specific and the config directories are writeable by your webserver process

I would try and see how it works out (if at all).
