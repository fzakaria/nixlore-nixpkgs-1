From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_15: init at 6.15
Date: Thu, 19 Jun 2025 06:26:58 +0000
Message-ID: <411046.c2986789217@nixpkgs.nixlore.dev>
In-Reply-To: <411046@nixpkgs.nixlore.dev>
References: <411046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411046#issuecomment-2986789217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why the hell did the built size increase so much between 6.14 and 6.15?
161M -> 245M unpacked on x86_64

Even the compressed size of the graphical ISO increased by at least 80 MiB, which is how I found this culprit.
