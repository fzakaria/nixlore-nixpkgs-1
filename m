From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password: startup screen appears blank due to Skia shader issues
Date: Sun, 14 Jan 2024 21:12:53 +0000
Message-ID: <278040.c1891073784@nixpkgs.nixlore.dev>
In-Reply-To: <278040@nixpkgs.nixlore.dev>
References: <278040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278040#issuecomment-1891073784
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I've disabled use hardware-accelartion in the advanced settings and it fixes the issue without having to override/modify the package/desktop-file with "--disable-gpu".

// cc @savannidgerinel
