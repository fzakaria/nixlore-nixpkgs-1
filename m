From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `samba` (cross-compilation) related to `heimdal`
Date: Wed, 06 Dec 2023 20:19:38 +0000
Message-ID: <271897.c1843627592@nixpkgs.nixlore.dev>
In-Reply-To: <271897@nixpkgs.nixlore.dev>
References: <271897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271897#issuecomment-1843627592
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed on `master`. Not sure what fixed it, but as of bf78e6a54601fc74d8d27fb918a420c84fb6f5b3 I can cross-compile `samba` for `armv7l`.
