From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-tools: adjust homepage to have index-able URL
Date: Mon, 07 Apr 2025 05:45:18 +0000
Message-ID: <396587.c2782081257@nixpkgs.nixlore.dev>
In-Reply-To: <396587@nixpkgs.nixlore.dev>
References: <396587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396587#issuecomment-2782081257
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely your SBOM tool must consider the src url, not meta.homepage? (meta.homepage value has no effect on the package output)
