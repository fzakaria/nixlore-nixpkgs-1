From: "C0rn3j" <C0rn3j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Tue, 06 May 2025 12:50:12 +0000
Message-ID: <271461.c2854456226@nixpkgs.nixlore.dev>
In-Reply-To: <271461@nixpkgs.nixlore.dev>
References: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-2854456226
X-GitHub-Login: C0rn3j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned that is (for now) expected and you will just have to ignore those.

I don't see why that should be the case for at least the ozone hinting, as that can be done through an env var, as I pointed out here https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-1934829672

`ELECTRON_OZONE_PLATFORM_HINT=auto`

Although I don't use Nix so there may be some nuance to this that I am missing.
