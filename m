From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add libGL.so.1 to vscode executable
Date: Thu, 07 Dec 2023 01:01:43 +0000
Message-ID: <272028.c1843963340@nixpkgs.nixlore.dev>
In-Reply-To: <272028@nixpkgs.nixlore.dev>
References: <272028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272028#issuecomment-1843963340
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, `--add-needed ${libglvnd}/lib/libEGL.so.1`
