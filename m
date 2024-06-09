From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: can not convert to pdf
Date: Sun, 09 Jun 2024 07:37:20 +0000
Message-ID: <318452.c2156368705@nixpkgs.nixlore.dev>
In-Reply-To: <318452@nixpkgs.nixlore.dev>
References: <318452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318452#issuecomment-2156368705
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind. When I tried to create `libtiff.so` link to `libtiff.so.6` on somewhere and running `wpspdf` with `LD_LIBRARY_PATH=/path/to/libtiff-so-link wpspdf`, PDF export working like a charm. 
Maybe the workaround is not working as expected.
