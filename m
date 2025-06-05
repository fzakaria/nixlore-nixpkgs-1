From: "ctrlaltf2" <ctrlaltf2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: 3.00 fails to build on NixOS 25.05 when enabling services.transmission
Date: Thu, 05 Jun 2025 02:31:14 +0000
Message-ID: <414072.c2942551930@nixpkgs.nixlore.dev>
In-Reply-To: <414072@nixpkgs.nixlore.dev>
References: <414072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414072#issuecomment-2942551930
X-GitHub-Login: ctrlaltf2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also breaks sunshine. Should be fixed once [miniupnpc@d691a0e8](https://github.com/miniupnp/miniupnp/commit/e263ab6f56c382e10fed31347ec68095d691a0e8) hits 25.05.
