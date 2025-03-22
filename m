From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 24.8.4.2 -> 24.8.5.2
Date: Sat, 22 Mar 2025 14:08:33 +0000
Message-ID: <390808.c2745287505@nixpkgs.nixlore.dev>
In-Reply-To: <390808@nixpkgs.nixlore.dev>
References: <390808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390808#issuecomment-2745287505
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the just-pushed version which disables both the tests previously seen failing after the font tricks.

So it gets to the pdfexport/pdfimport failing tests in less than 75 minutes on my new setup, and without interferring with anything going on on the laptop, not that bad.
