From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disko: 1.8.2 -> 1.9.0
Date: Tue, 29 Oct 2024 07:42:54 +0000
Message-ID: <352015.r2401009093@nixpkgs.nixlore.dev>
In-Reply-To: <352015@nixpkgs.nixlore.dev>
References: <352015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352015#pullrequestreview-2401009093
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Among other things, this fixes an incompatibility with 24.05. Luckily, this incompatibility was only introduced in v1.7.0, while 24.05 still contains v1.6.1, so there's no need to backport this.

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
