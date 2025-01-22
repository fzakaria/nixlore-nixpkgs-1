From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opensubdiv on CUDA
Date: Wed, 22 Jan 2025 11:17:28 +0000
Message-ID: <375740.c2606966375@nixpkgs.nixlore.dev>
In-Reply-To: <375740@nixpkgs.nixlore.dev>
References: <375740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375740#issuecomment-2606966375
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect you have gotten very unlucky and hit the race in opensubdiv’s build; see https://github.com/NixOS/nixpkgs/pull/249640 and the upstream issue linked from there. Does it succeed on rebuild? What CPU do you have?
