From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcl: misc cleanups
Date: Sun, 19 Jan 2025 10:54:24 +0000
Message-ID: <373913.r2560974585@nixpkgs.nixlore.dev>
In-Reply-To: <373913@nixpkgs.nixlore.dev>
References: <373913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373913#pullrequestreview-2560974585
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Boost needs to be pinned to 1.86 due to use of `boost::asio::io_service`

I can do it in another PR or you can update it here.

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
