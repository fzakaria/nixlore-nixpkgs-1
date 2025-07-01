From: "0david0mp" <0david0mp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: get gtk dialogs working
Date: Tue, 01 Jul 2025 17:02:37 +0000
Message-ID: <421226.c3024854571@nixpkgs.nixlore.dev>
In-Reply-To: <421226@nixpkgs.nixlore.dev>
References: <421226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421226#issuecomment-3024854571
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the new changes will solve triple wrapping (only double wrapping, as its unavoidable as stated on line 138).  See the manual [here](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped).
