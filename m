From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: Add libvirt
Date: Mon, 28 Oct 2024 19:28:25 +0000
Message-ID: <351951.c2442446316@nixpkgs.nixlore.dev>
In-Reply-To: <351951@nixpkgs.nixlore.dev>
References: <351951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351951#issuecomment-2442446316
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this change will help at all, if you want to use the `--server` flag you need to have build the corresponding buildserver image beforehand with the makebuildserver script from the fdroidserver git repository
