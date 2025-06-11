From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build
Date: Wed, 11 Jun 2025 11:25:48 +0000
Message-ID: <415823.c2962311757@nixpkgs.nixlore.dev>
In-Reply-To: <415823@nixpkgs.nixlore.dev>
References: <415823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415823#issuecomment-2962311757
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libavif/libheif/libjxl for Darwin so that macOS users can still use those image formats? Especially given that iPhones use HEIF and uploading photos is a typical use-case.
