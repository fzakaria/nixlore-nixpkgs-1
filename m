From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix error on nixos-rebuild if no profiles are present
Date: Fri, 02 Feb 2024 23:27:51 +0000
Message-ID: <283900.c1924900876@nixpkgs.nixlore.dev>
In-Reply-To: <283900@nixpkgs.nixlore.dev>
References: <283900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283900#issuecomment-1924900876
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for your suggested fix!  This bugs me for some time now.  I had a closer look and just uploaded #285915 which tries to fix the problem at its root (broken check in `aa-remove-unknown`).  Maybe you want to have a look. :)
