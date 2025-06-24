From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "electron-cash: remove" (partially)
Date: Tue, 24 Jun 2025 23:16:11 +0000
Message-ID: <419708.c3002129339@nixpkgs.nixlore.dev>
In-Reply-To: <419708@nixpkgs.nixlore.dev>
References: <419708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419708#issuecomment-3002129339
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to `pyproject = true`. There seems to be runtime some future-compatibility warnings about .proto files being too old, probably related to https://github.com/Electron-Cash/Electron-Cash/pull/3029. I assume it's fine for now and I don't use its passkey functionality.
