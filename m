From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: enable Geopoly, Math functions and RBU extensions
Date: Tue, 03 Jun 2025 08:35:22 +0000
Message-ID: <403958.c2934139767@nixpkgs.nixlore.dev>
In-Reply-To: <403958@nixpkgs.nixlore.dev>
References: <403958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403958#issuecomment-2934139767
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is almost no point in building any packages that depend on sqlite, since the mere presence of some new extensions shouldn't cause build failures. So I'll just merge it now.
