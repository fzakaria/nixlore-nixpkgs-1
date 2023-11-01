From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: fix RPATH issues and infiniband build
Date: Wed, 01 Nov 2023 10:04:54 +0000
Message-ID: <264563.c1788702602@nixpkgs.nixlore.dev>
In-Reply-To: <264563@nixpkgs.nixlore.dev>
References: <264563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264563#issuecomment-1788702602
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @sheepforce This does not solve the problem completely, but you may want to use it with infiniband/omnipath interfaces anyway?

Wonderful! This should resolve my problems for now and allow me to use CP2K with MVAPICH2 on an OmniPath cluster, yes.
