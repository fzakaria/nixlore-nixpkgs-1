From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: protobuf_21 -> protobuf
Date: Tue, 01 Jul 2025 10:06:35 +0000
Message-ID: <419335.c3023141693@nixpkgs.nixlore.dev>
In-Reply-To: <419335@nixpkgs.nixlore.dev>
References: <419335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419335#issuecomment-3023141693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like opencv sets a default in many places https://github.com/opencv/opencv/issues/23752

I think the compilers have an inbuilt default, I don't think we set that by default but it could also be burried somewhere deep. Maybe see https://github.com/NixOS/nixpkgs/pull/218671 and https://github.com/NixOS/nixpkgs/pull/255979
