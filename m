From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Thu, 22 Feb 2024 18:45:11 +0000
Message-ID: <289799.c1960048082@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1960048082
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please switch the order of the commits so that you first add yourself as maintainer and then unit the package? Otherwise the first commit will throw eval errors on bisect or similar activity
