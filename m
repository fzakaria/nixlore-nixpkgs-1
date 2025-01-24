From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: pin boost186
Date: Fri, 24 Jan 2025 22:31:08 +0000
Message-ID: <376529.c2613518945@nixpkgs.nixlore.dev>
In-Reply-To: <376529@nixpkgs.nixlore.dev>
References: <376529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376529#issuecomment-2613518945
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, this one does use the new `io_context`, but not in a way that works with Boost 1.87.

`error: no matching function for call to 'boost::asio::io_context::run(boost::system::error_code&)'`
