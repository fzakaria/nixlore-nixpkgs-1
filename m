From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: protobuf_21 -> protobuf
Date: Wed, 25 Jun 2025 00:08:25 +0000
Message-ID: <419335.c3002204715@nixpkgs.nixlore.dev>
In-Reply-To: <419335@nixpkgs.nixlore.dev>
References: <419335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419335#issuecomment-3002204715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I remember we need to check the configure log and/or the cmake file to see what is happening there. At least the cmake file should contain some version constraint or condition and will then log that the feature was disabled or skipped or similar.
