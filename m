From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: update provisioning patches to 1.4.0
Date: Fri, 01 Nov 2024 12:31:52 +0000
Message-ID: <352857.c2451799616@nixpkgs.nixlore.dev>
In-Reply-To: <352857@nixpkgs.nixlore.dev>
References: <352857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352857#issuecomment-2451799616
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was only able to build `tests.kanidm-provisioning` when setting `doCheck = false` on the kanidm build itself since my machine doesn't have enough RAM to build the package tests. Will have to wait for ofborg to build that.
