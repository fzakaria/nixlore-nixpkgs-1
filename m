From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: init at 1.2025.014
Date: Sun, 04 Oct 2026 15:11:25 +0000
Message-ID: <377423.c5981432717@nixpkgs.nixlore.dev>
In-Reply-To: <377423@nixpkgs.nixlore.dev>
References: <377423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377423#issuecomment-5981432717
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wattmto.
  OpenAI now ships an official Linux desktop app, and I'm working on adding Linux support to the existing chatgpt package.
Since the Linux and macOS artifacts currently have different upstream versions and packaging formats (.deb vs .zip/.app), I'm considering keeping a single chatgpt attribute while splitting the platform-specific implementation, similar to proton-pass (linux.nix / darwin.nix).
Before I go further with the refactor, would you be okay with that approach, or would you prefer a different structure?
