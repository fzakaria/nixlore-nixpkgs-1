From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Sun, 10 Mar 2024 19:48:10 +0000
Message-ID: <294793.c1987343193@nixpkgs.nixlore.dev>
In-Reply-To: <294793@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#issuecomment-1987343193
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see now that the source given by `fetchPypi` includes all the frontend files, so no need to manually generate it with nodejs.
