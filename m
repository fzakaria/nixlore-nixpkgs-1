From: "sgrimee" <sgrimee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librenms: 23.9.1 -> 24.7.0
Date: Tue, 25 Jun 2024 08:59:45 +0000
Message-ID: <312805.c2188357646@nixpkgs.nixlore.dev>
In-Reply-To: <312805@nixpkgs.nixlore.dev>
References: <312805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312805#issuecomment-2188357646
X-GitHub-Login: sgrimee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating without adjusting the `lnms` script will break polling, see #322344 for suggested fix
