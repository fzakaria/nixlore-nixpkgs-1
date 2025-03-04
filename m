From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 21:28:06 +0000
Message-ID: <386768.c2698969228@nixpkgs.nixlore.dev>
In-Reply-To: <386768@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#issuecomment-2698969228
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I found it, they are using doctests and most of their doctests are refering to /tmp/foobar as a directory causing a race condition. @felbinger what should we do in that case?
