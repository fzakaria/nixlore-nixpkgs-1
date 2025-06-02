From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: enable Geopoly, Math functions and RBU extensions
Date: Mon, 02 Jun 2025 08:12:44 +0000
Message-ID: <403958.c2929357447@nixpkgs.nixlore.dev>
In-Reply-To: <403958@nixpkgs.nixlore.dev>
References: <403958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403958#issuecomment-2929357447
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build sqlite

staging-next was just branched off staging, maybe it will work now. The issue is that ofborg allocates one hour per PR, and that is not enough to complete the stdenv bootstrap on staging.
