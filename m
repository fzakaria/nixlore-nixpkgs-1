From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoreDNS externalPlugins not working as expected (missing go.sum entry)
Date: Wed, 29 Oct 2025 16:41:55 +0000
Message-ID: <307750.c3462637281@nixpkgs.nixlore.dev>
In-Reply-To: <307750@nixpkgs.nixlore.dev>
References: <307750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307750#issuecomment-3462637281
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue on 25.05.20251022.c8aa8cc

Building with coredns-tailscale still fails.

---

`go mod tidy` before the `go mod vendor` does indeed fix it. 
But for reason that I do not understand I could not make that changes be applied with a `overrideAttrs` instead I had to make a copy of the `package.nix` changes there.
