From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera-qcam: init
Date: Tue, 30 Jan 2024 09:17:40 +0000
Message-ID: <284964.c1916394541@nixpkgs.nixlore.dev>
In-Reply-To: <284964@nixpkgs.nixlore.dev>
References: <284964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284964#issuecomment-1916394541
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall diff LGTM, maybe we should just ship the Qt5 build for now until upstream catches up though?

Quoting the patch:

> Open source Qt 5 has been effectively end of life since the release of Qt 6, and Qt 6 has current LTS releases now.

I'd rather not introduce another qt5 dependency into nixpkgs ;-)
