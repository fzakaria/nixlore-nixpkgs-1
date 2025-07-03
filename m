From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: protobuf_21 -> protobuf
Date: Thu, 03 Jul 2025 07:03:40 +0000
Message-ID: <419335.c3031118267@nixpkgs.nixlore.dev>
In-Reply-To: <419335@nixpkgs.nixlore.dev>
References: <419335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419335#issuecomment-3031118267
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @autra @SuperSandro2000 @phanirithvij since you've all previously discussed OpenCV/protobuf in one way or another, what needs to be done to validate whether a protobuf bump is acceptable?

Imo, apart from a successful build, a check that upstream supports it and some testing. Relevant thread (where we decided *not* to bump protobuf), which in summary was "bumping CXX is risky, let's not do it now": https://github.com/NixOS/nixpkgs/pull/375774#discussion_r1983803398
