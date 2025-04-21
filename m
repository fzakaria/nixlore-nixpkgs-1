From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.23.1 -> 0.23.2
Date: Mon, 21 Apr 2025 07:44:18 +0000
Message-ID: <400482.c2817860983@nixpkgs.nixlore.dev>
In-Reply-To: <400482@nixpkgs.nixlore.dev>
References: <400482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400482#issuecomment-2817860983
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

given the content of this update (32bit build failure and biosnoop.bt fix), our tests won't find anything useful this time either, let's save ofborg some compute time...

FWIW I had a look at the biosnoop fix and it makes sense to me

@NixOS/nixpkgs-merge-bot merge
