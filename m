From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql-workbench-8.0.38
Date: Mon, 30 Dec 2024 17:06:21 +0000
Message-ID: <369428.c2565723987@nixpkgs.nixlore.dev>
In-Reply-To: <369428@nixpkgs.nixlore.dev>
References: <369428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369428#issuecomment-2565723987
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the latest swig bump worked for me (it was included in the latest staging-next -> master merge)
