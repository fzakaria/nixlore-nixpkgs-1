From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Wed, 14 Feb 2024 12:19:51 +0000
Message-ID: <280062.c1943661594@nixpkgs.nixlore.dev>
In-Reply-To: <280062@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#issuecomment-1943661594
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider using `proj.[passthru.]withProjData` instead of function parameter (see: https://github.com/NixOS/nixpkgs/pull/281739 
 for example).
