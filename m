From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Tue, 28 Jan 2025 17:04:01 +0000
Message-ID: <363371.c2619579960@nixpkgs.nixlore.dev>
In-Reply-To: <363371@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#issuecomment-2619579960
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the v1.1.0 tag does not have any tests at the moment.

Right, and bk7231tools wants py-datastruct ≈ 1, not the new version 2.

In that case I would suggest to:
- put a comment in py-datastruct to enable tests if updated to version 2
- ask bk7231tools developer to check if they are affected by the breaking changes in py-datastruct v2
