From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Mon, 25 Dec 2023 13:04:09 +0000
Message-ID: <276299.c1868976622@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1868976622
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though it looks like OfBorg (the auto build system) got an error on darwin
https://logs.ofborg.org/?key=nixos/nixpkgs.276299&attempt_id=f7a81de4-d2f5-45e2-a632-e57c6d265482

Some tests are maybe trying to create directories in places where they dont have permission
