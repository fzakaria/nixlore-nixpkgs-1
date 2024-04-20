From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ocrmypdf: 16.1.2 -> 16.2.0
Date: Sat, 20 Apr 2024 20:32:27 +0000
Message-ID: <305616.c2067774921@nixpkgs.nixlore.dev>
In-Reply-To: <305616@nixpkgs.nixlore.dev>
References: <305616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305616#issuecomment-2067774921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I patch OCRmyPDF to use pillow-heif rather than adding pi-heif as a package?

Ugh … they don't like the GPL 2.0 library that wheels are distributed under, so they fork with a new name. Yes, please.
