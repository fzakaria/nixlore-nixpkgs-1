From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.1.49 -> 16.1.51
Date: Mon, 29 Jan 2024 08:34:36 +0000
Message-ID: <284620.c1914203328@nixpkgs.nixlore.dev>
In-Reply-To: <284620@nixpkgs.nixlore.dev>
References: <284620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284620#issuecomment-1914203328
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The timeout in `src/sage/libs/giac/__init__.py` is known and has happened before on our CI (e.g., https://github.com/NixOS/nixpkgs/pull/218014#issuecomment-1556974628).
