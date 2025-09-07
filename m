From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider moving php8XPackages to by-name
Date: Sun, 07 Sep 2025 10:46:08 +0000
Message-ID: <416911.c3263684327@nixpkgs.nixlore.dev>
In-Reply-To: <416911@nixpkgs.nixlore.dev>
References: <416911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416911#issuecomment-3263684327
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a mistake. I believe it was @jtojnar that explained to me that if a programs output is dependent on the php version, then it should be in phpPackages.

Take php-cs-fixer for example. Yes, this is a CLI app, but it is still meant for PHP development. It depends on the PHP version, and when moved to by-name it'll just take the latest PHP version.

I think this goes for the entire list above, they were in the set on purpose.
