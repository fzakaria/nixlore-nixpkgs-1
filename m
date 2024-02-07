From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.colorlog: 6.8.0 -> 6.8.2
Date: Wed, 07 Feb 2024 00:01:58 +0000
Message-ID: <284695.c1930982874@nixpkgs.nixlore.dev>
In-Reply-To: <284695@nixpkgs.nixlore.dev>
References: <284695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284695#issuecomment-1930982874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 packages failed to build:
> * apache-airflow
> * apache-airflow.dist
> * python312Packages.segments
> * python312Packages.segments.dist

apache-airflow will be fixed by #286828 and segments is just as broken on master
