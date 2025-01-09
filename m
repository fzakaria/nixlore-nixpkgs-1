From: "kleifgch" <kleifgch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud-Client did not start: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Date: Thu, 09 Jan 2025 12:19:23 +0000
Message-ID: <368365.c2580019758@nixpkgs.nixlore.dev>
In-Reply-To: <368365@nixpkgs.nixlore.dev>
References: <368365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368365#issuecomment-2580019758
X-GitHub-Login: kleifgch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it sounds like the crash is caused by OpenGL problems rather than the locale. You could try using [nixGL](https://github.com/nix-community/nixGL).
