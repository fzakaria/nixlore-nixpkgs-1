From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Sat, 18 Nov 2023 22:40:26 +0000
Message-ID: <264410.c1817667393@nixpkgs.nixlore.dev>
In-Reply-To: <264410@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#issuecomment-1817667393
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unzip:  cannot find or open libfprint-2-tod1-elan_.04.zip, libfprint-2-tod1-elan_.04.zip.zip or libfprint-2-tod1-elan_.>`
fails to build

Pushed a fix moving unpacking of the subzip to `fetchzip`
