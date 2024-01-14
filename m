From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qmltermwidget: Fetch patch to Lomiri's patch series
Date: Sun, 14 Jan 2024 22:59:48 +0000
Message-ID: <275475.c1891101812@nixpkgs.nixlore.dev>
In-Reply-To: <275475@nixpkgs.nixlore.dev>
References: <275475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275475#issuecomment-1891101812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it sets the owner on every call -- seems ideally that would happen just once when the instance is created.
> 
> AFAIU, it _does_ only set it once.

that works for me -- preventing SIGABRT is a definite improvement.
