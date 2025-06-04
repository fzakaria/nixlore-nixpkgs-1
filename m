From: "vaxerski" <vaxerski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 14:59:56 +0000
Message-ID: <413682.c2940376172@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940376172
X-GitHub-Login: vaxerski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cairo's parser is slow and would very often deny loading images. That's why we moved. Libspng loads more pngs ootb.
