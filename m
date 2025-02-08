From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: use headless ghostscript in imagemagick
Date: Sat, 08 Feb 2025 07:50:52 +0000
Message-ID: <380153.c2644618647@nixpkgs.nixlore.dev>
In-Reply-To: <380153@nixpkgs.nixlore.dev>
References: <380153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380153#issuecomment-2644618647
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR's paperless still depends on regular `ghostscript` (`ghostscript-with-X`) via `ocrmypdf`.
