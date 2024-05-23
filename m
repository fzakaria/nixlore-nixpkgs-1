From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.17.0 -> 1.18.0
Date: Thu, 23 May 2024 15:48:10 +0000
Message-ID: <313904.c2127469548@nixpkgs.nixlore.dev>
In-Reply-To: <313904@nixpkgs.nixlore.dev>
References: <313904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313904#issuecomment-2127469548
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a hash mismatch building on `aarch64-darwin`.
```
specified: sha256-vYN245vMt/NjISaaFSXOkELONVld6knaKbi5FiN/0tA=
got:    sha256-RwTJhMMdJHgsJYaFSRgdyFEOOosgIkQArUs+6iYXNnE=
```

Not sure why...
