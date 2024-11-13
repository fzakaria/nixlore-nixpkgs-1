From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd leaks file descriptors
Date: Wed, 13 Nov 2024 14:11:25 +0000
Message-ID: <355205.c2473730886@nixpkgs.nixlore.dev>
In-Reply-To: <355205@nixpkgs.nixlore.dev>
References: <355205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355205#issuecomment-2473730886
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why this is NixOS-specific. Can you elaborate? It sounds like an upstream bug that should be backported?

I have tested it with fedora 41 - systemd 256.7, kernel 6.11.7 - this distribution does not suffer from this bug. The package they build does not contain any patches targeting bpf as far as I can tell https://src.fedoraproject.org/rpms/systemd/tree/f41
