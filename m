From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edcas-client: init at 0.2.6
Date: Tue, 16 Jan 2024 12:06:29 +0000
Message-ID: <280601.c1893612944@nixpkgs.nixlore.dev>
In-Reply-To: <280601@nixpkgs.nixlore.dev>
References: <280601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280601#issuecomment-1893612944
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, you didn't remove the `Cargo.lock` file from the commit (since you removed the import)

Yes, I was able to remove the explicit Cargo.lock import and have it still fetch it.
However the CI here fails without the file so I added it back. If you have a better idea to make this work, please tell me.

Also thank a lot for looking over this PR!
