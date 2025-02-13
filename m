From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:34:19 +0000
Message-ID: <381653.c2656021871@nixpkgs.nixlore.dev>
In-Reply-To: <381653@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#issuecomment-2656021871
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a module/library and an application with binaries with CLI interaction. There are other packages which are not included in nixpkgs which use `pykickstart` as a library but those have their own RPM/Fedora-specific dependencies because of which, they cannot be included in nixpkgs. Therefore, this source can only be consumed as a CLI application, not a module/library.
