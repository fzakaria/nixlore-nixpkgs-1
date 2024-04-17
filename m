From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: Adding sparse protocol
Date: Wed, 17 Apr 2024 13:47:46 +0000
Message-ID: <304583.c2061306404@nixpkgs.nixlore.dev>
In-Reply-To: <304583@nixpkgs.nixlore.dev>
References: <304583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304583#issuecomment-2061306404
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, some modifications were made looking for:

- Add support for download URL because could be or not the same than index URL.
- Modify less amount of code as possible.
- Add a basic sparse test as solicited.

Hope everything seems good enough now.
