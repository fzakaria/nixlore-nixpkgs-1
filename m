From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Tue, 03 Jun 2025 00:11:35 +0000
Message-ID: <410404.c2932953848@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2932953848
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of explicitly calling `strip` I would change it to pass `dontFixup = false` to the unwrapped derivation if you’re using the wrapper
