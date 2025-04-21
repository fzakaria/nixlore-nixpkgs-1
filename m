From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Mon, 21 Apr 2025 15:08:26 +0000
Message-ID: <398443.c2818708507@nixpkgs.nixlore.dev>
In-Reply-To: <398443@nixpkgs.nixlore.dev>
References: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443#issuecomment-2818708507
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: LDC 1.41.0-beta1 includes the fix, so its output should be 15.4-compatible. However, the official macOS release binaries for 1.41.0-beta1 were produced by 1.35.0 or 1.39.0 depending on architecture, and [won't run on macOS 15.4 themselves](https://github.com/ldc-developers/ldc/issues/4899#issuecomment-2818297632), so they probably shouldn't be used as the bootstrap compiler.
