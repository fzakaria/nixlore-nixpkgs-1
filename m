From: "pnelson" <pnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Sun, 24 Mar 2024 01:41:31 +0000
Message-ID: <298150.c2016658808@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2016658808
X-GitHub-Login: pnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't want to wait and don't actively use a fingerprint sensor `services.fprintd.enable = false;` has been working for me without any noticeable drawbacks.
