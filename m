From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Sat, 14 Dec 2024 05:53:26 +0000
Message-ID: <347825.c2542840600@nixpkgs.nixlore.dev>
In-Reply-To: <347825@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#issuecomment-2542840600
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please specify nodejs 20 explicitly, there is a build error with nodejs 22 (which will be the new default very soon).

(you need to override the nodejs used by yarn)
