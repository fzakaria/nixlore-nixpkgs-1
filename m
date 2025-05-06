From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedscope: init at 1.22.2
Date: Tue, 06 May 2025 02:39:07 +0000
Message-ID: <402996.c2853117252@nixpkgs.nixlore.dev>
In-Reply-To: <402996@nixpkgs.nixlore.dev>
References: <402996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402996#issuecomment-2853117252
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the Darwin build locally and it seems to be a problem where `node-gyp` tries to build something and it fails to link against Node.js 22.

EDIT: it seems to be due to https://github.com/nodejs/nan/issues/942
