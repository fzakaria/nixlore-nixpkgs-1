From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: disable mbrola by default because it is very big
Date: Sun, 22 Oct 2023 07:16:19 +0000
Message-ID: <261281.c1774017143@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281#issuecomment-1774017143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some places it's a build-time dependency causing lots of rebuild work (e.g. for chromium IIRC), so some refactoring would need to be done to even make it possible to make this pluggable.
