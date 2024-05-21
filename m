From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: n8n (on aarch64-linux)
Date: Tue, 21 May 2024 20:45:31 +0000
Message-ID: <313388.c2123413344@nixpkgs.nixlore.dev>
In-Reply-To: <313388@nixpkgs.nixlore.dev>
References: <313388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313388#issuecomment-2123413344
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the optional dependency `@sap/hana-client` fixes this issue. It is not used anywhere in the code, and basic functionality works without it.
