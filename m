From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanpage does not support OCR even though tesseract is installed
Date: Fri, 17 Jan 2025 17:48:06 +0000
Message-ID: <315039.c2598883311@nixpkgs.nixlore.dev>
In-Reply-To: <315039@nixpkgs.nixlore.dev>
References: <315039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315039#issuecomment-2598883311
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can override `tesseractLanguages = null;` to enable all languages (and avoid rebuilding tesseract).
